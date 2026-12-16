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

#pragma once

#include <libsolutil/Assertions.h>
#include <liblangutil//Exceptions.h>

#include <array>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <string>

namespace solidity::evmasm
{
/// Virtual machine bytecode instruction. Forward declared from libevmasm/Instruction.h
enum class Instruction: uint8_t;
}

namespace solidity::langutil
{

/**
 * A version specifier of the EVM we want to compile to.
 * Defaults to the latest version deployed on Ethereum Mainnet at the time of compiler release.
 */
class EVMVersion
{
public:
	EVMVersion() = default;

	static EVMVersion current() { return {currentVersion}; }

	static EVMVersion constexpr constantinople() { return {Version::Constantinople}; }
	static EVMVersion constexpr petersburg() { return {Version::Petersburg}; }
	static EVMVersion constexpr istanbul() { return {Version::Istanbul}; }
	static EVMVersion constexpr berlin() { return {Version::Berlin}; }
	static EVMVersion constexpr london() { return {Version::London}; }
	static EVMVersion constexpr paris() { return {Version::Paris}; }
	static EVMVersion constexpr shanghai() { return {Version::Shanghai}; }
	static EVMVersion constexpr cancun() { return {Version::Cancun}; }
	static EVMVersion constexpr prague() { return {Version::Prague}; }
	static EVMVersion constexpr osaka() { return {Version::Osaka}; }
	static EVMVersion constexpr amsterdam() { return {Version::Amsterdam}; }
	static EVMVersion constexpr bogota() { return {Version::Bogota}; }
	static EVMVersion constexpr bogotaVariableClaims() { return {Version::Bogota, VariableClaims}; }
	static EVMVersion constexpr future() { return {Version::Future}; }

	static auto constexpr allVersions() {
		return std::array{
			constantinople(),
			petersburg(),
			istanbul(),
			berlin(),
			london(),
			paris(),
			shanghai(),
			cancun(),
			prague(),
			osaka(),
			amsterdam(),
			bogota(),
			bogotaVariableClaims(),
			future(),
		};
	}

	static std::optional<EVMVersion> fromString(std::string const& _version);

	bool isExperimental() const {
		solAssert(Version::Future > currentVersion);
		return m_version > currentVersion;
	}

	auto operator<=>(EVMVersion const&) const = default;

	std::string name() const
	{
		switch (m_version)
		{
		case Version::Constantinople: return "constantinople";
		case Version::Petersburg: return "petersburg";
		case Version::Istanbul: return "istanbul";
		case Version::Berlin: return "berlin";
		case Version::London: return "london";
		case Version::Paris: return "paris";
		case Version::Shanghai: return "shanghai";
		case Version::Cancun: return "cancun";
		case Version::Prague: return "prague";
		case Version::Osaka: return "osaka";
		case Version::Amsterdam: return "amsterdam";
		case Version::Bogota: return bogotaName();
		case Version::Future: return "@future";
		}
		util::unreachable();
	}

	bool hasCLZ() const { return *this >= osaka(); }
	bool hasChainID() const { return *this >= istanbul(); }
	bool hasSelfBalance() const { return *this >= istanbul(); }
	bool hasBaseFee() const { return *this >= london(); }
	bool hasBlobBaseFee() const { return *this >= cancun(); }
	bool hasPrevRandao() const { return *this >= paris(); }
	bool hasPush0() const { return *this >= shanghai(); }
	bool hasBlobHash() const { return *this >= cancun(); }
	bool hasMcopy() const { return *this >= cancun(); }
	bool supportsTransientStorage() const { return *this >= cancun(); }
	bool hasSlotNum() const { return *this >= amsterdam(); }
	/// EIP-8141: APPROVE, TXPARAM, FRAMEDATALOAD, FRAMEDATACOPY, FRAMEPARAM and HASCLAIM.
	bool hasFrameTransactions() const { return *this >= bogota() && !(m_changes & Frames); }
	bool hasVariableClaims() const { return m_changes & VariableClaims; }
	/// EIP-7906: TXTRACE and EVENTDATACOPY.
	bool hasTransactionTrace() const { return *this >= future() || (m_changes & Trace); }
	/// EIP-7851: SETSELFDELEGATE.
	bool hasSelfDelegate() const { return *this >= bogota() && !(m_changes & SelfDelegate); }
	bool hasSetCodeFrom() const { return m_changes & SetCodeFrom; }
	constexpr size_t reachableStackDepth() const { return 16; }

	bool hasOpcode(evmasm::Instruction _opcode) const;

private:
	enum class Version {
		// Homestead, -- support dropped
		// TangerineWhistle, -- support dropped
		// SpuriousDragon, -- support dropped
		// Byzantium, -- support dropped
		Constantinople,
		Petersburg,
		Istanbul,
		Berlin,
		London,
		Paris,
		Shanghai,
		Cancun,
		Prague,
		Osaka,
		Amsterdam,
		Bogota,
		Future,
	};
	static auto constexpr currentVersion = Version::Osaka;

	// Bits describe changes relative to devnet-0. The first four proposals are on by default.
	enum Proposal: uint16_t
	{
		Frames = 1 << 0, SelfDelegate = 1 << 1, Recovery = 1 << 2, Proposal8483 = 1 << 3,
		Trace = 1 << 4, SetCodeFrom = 1 << 5, Proposal8250 = 1 << 6, VerifyOnly = 1 << 7,
		VariableClaims = 1 << 8, Wide = 1 << 9, Mixed = 1 << 10, SSZ = 1 << 11
	};
	static constexpr uint16_t defaults = Frames | SelfDelegate | Recovery | Proposal8483;
	std::string bogotaName() const;
	constexpr EVMVersion(Version _version, uint16_t _changes = 0): m_version(_version), m_changes(_changes) {}

	Version m_version = currentVersion;
	uint16_t m_changes = 0;
};

}
