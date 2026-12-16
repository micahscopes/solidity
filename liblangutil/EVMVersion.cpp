/*
	This file is part of solidity.

	solidity is free software: you can redistribute it and/or modify
	it under the terms of the GNU General Public License as published by
	the Free Software Foundation, either version 3 of the License, or
	(at your option) any later version.

	solidity is distributed in the hope that it will be useful,
	but WITHOUT ANY WARRANTY; without even the implied warranty of
	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
	GNU General Public License for more details.

	You should have received a copy of the GNU General Public License
	along with solidity.  If not, see <http://www.gnu.org/licenses/>.
*/
// SPDX-License-Identifier: GPL-3.0
/**
 * EVM versioning.
 */

#include <liblangutil/EVMVersion.h>
#include <libevmasm/Instruction.h>

#include <algorithm>
#include <string_view>

using namespace solidity;
using namespace solidity::evmasm;
using namespace solidity::langutil;

namespace
{
constexpr std::array<std::string_view, 12> proposals{
	"8141", "7851", "8151", "8483", "7906", "8298", "8250", "12907", "12930", "12931", "12932", "12845"
};
}

std::optional<EVMVersion> EVMVersion::fromString(std::string const& _version)
{
	std::string_view rest(_version);
	if (!rest.starts_with("bogota"))
	{
		for (auto const& version: allVersions())
			if (_version == version.name())
				return version;
		return std::nullopt;
	}

	rest.remove_prefix(6);
	uint16_t enabled = defaults;
	while (!rest.empty())
	{
		char const sign = rest.front();
		if (sign != '+' && sign != '-')
			return std::nullopt;
		rest.remove_prefix(1);
		auto const number = rest.substr(0, rest.find_first_of("+-"));
		auto const it = std::find(proposals.begin(), proposals.end(), number);
		if (it == proposals.end())
			return std::nullopt;
		uint16_t const bit = uint16_t(1 << (it - proposals.begin()));
		if (sign == '+')
			enabled |= bit;
		else if (enabled & bit)
			enabled &= ~bit;
		else
			return std::nullopt;
		rest.remove_prefix(number.size());
	}
	if (
		((enabled & SelfDelegate) && (enabled & SetCodeFrom)) ||
		(!(enabled & Frames) && (enabled & (Trace | VerifyOnly | VariableClaims | Wide | Mixed | SSZ))) ||
		(bool(enabled & Wide) != bool(enabled & Mixed)) ||
		((enabled & Wide) && !(enabled & VariableClaims)) ||
		((enabled & SSZ) && (enabled & VariableClaims))
	)
		return std::nullopt;
	return EVMVersion(Version::Bogota, uint16_t(enabled ^ defaults));
}

std::string EVMVersion::bogotaName() const
{
	std::string result = "bogota";
	for (size_t i = 0; i < proposals.size(); ++i)
		if (m_changes & (1 << i))
		{
			result += (defaults & (1 << i)) ? '-' : '+';
			result += proposals[i];
		}
	return result;
}

bool EVMVersion::hasOpcode(Instruction _opcode) const
{
	if (evmasm::isFrameTransactionInstruction(_opcode))
		return hasFrameTransactions();
	if (evmasm::isTransactionTraceInstruction(_opcode))
		return hasTransactionTrace();

	switch (_opcode)
	{
	case Instruction::CLZ:
		return hasCLZ();
	case Instruction::CHAINID:
		return hasChainID();
	case Instruction::SELFBALANCE:
		return hasSelfBalance();
	case Instruction::BASEFEE:
		return hasBaseFee();
	case Instruction::BLOBHASH:
		return hasBlobHash();
	case Instruction::BLOBBASEFEE:
		return hasBlobBaseFee();
	case Instruction::SLOTNUM:
		return hasSlotNum();
	case Instruction::SETSELFDELEGATE:
		return hasSelfDelegate() || hasSetCodeFrom();
	case Instruction::PUSH0:
		return hasPush0();
	case Instruction::MCOPY:
		return hasMcopy();
	case Instruction::TSTORE:
	case Instruction::TLOAD:
		return supportsTransientStorage();
	default:
		return true;
	}
}
