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
 * Unit tests for the EVMVersion class.
 */

#include <liblangutil/EVMVersion.h>
#include <libevmasm/Instruction.h>

#include <test/Common.h>

#include <boost/test/unit_test.hpp>

#include <cstdint>
#include <map>

using namespace solidity::evmasm;

namespace solidity::langutil::test
{

BOOST_AUTO_TEST_SUITE(EVMVersionTest)

BOOST_AUTO_TEST_CASE(has_opcode)
{
	// Opcodes introduced by the frame transaction and transaction trace proposals,
	// mapped to the version that introduced them.
	std::map<Instruction, EVMVersion> const introducedIn{
		{Instruction::APPROVE, EVMVersion::bogota()},
		{Instruction::TXPARAM, EVMVersion::bogota()},
		{Instruction::FRAMEDATALOAD, EVMVersion::bogota()},
		{Instruction::FRAMEDATACOPY, EVMVersion::bogota()},
		{Instruction::FRAMEPARAM, EVMVersion::bogota()},
		{Instruction::HASCLAIM, EVMVersion::bogota()},
		// EIP-7906 transaction trace instructions are only available in @future.
		{Instruction::TXTRACE, EVMVersion::future()},
		{Instruction::EVENTDATACOPY, EVMVersion::future()},
		{Instruction::SETSELFDELEGATE, EVMVersion::bogota()},
	};

	for (EVMVersion const& version: EVMVersion::allVersions())
		for (auto const& [instruction, introduced]: introducedIn)
		{
			bool const expected = version >= introduced;
			BOOST_CHECK_MESSAGE(
				version.hasOpcode(instruction) == expected,
				instructionInfo(instruction, version).name << " on " << version.name() <<
				": expected " << (expected ? "available" : "unavailable")
			);
		}
}

BOOST_AUTO_TEST_CASE(set_self_delegate_availability)
{
	BOOST_CHECK_EQUAL(static_cast<uint8_t>(Instruction::SETSELFDELEGATE), 0xa7);
	for (EVMVersion const version: EVMVersion::allVersions())
	{
		bool const expected = version >= EVMVersion::bogota();
		BOOST_CHECK_EQUAL(version.hasSelfDelegate(), expected);
		BOOST_CHECK_EQUAL(version.hasOpcode(Instruction::SETSELFDELEGATE), expected);
		BOOST_CHECK_EQUAL(
			instructionInfo(Instruction::SETSELFDELEGATE, version).name, "SETSELFDELEGATE"
		);
	}
}

BOOST_AUTO_TEST_SUITE_END()

}
