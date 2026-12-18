# frozen_string_literal: true

require 'spec_helper'

RSpec.describe SepaFileParser::Camt052::Report do
  context 'version 2' do
    let(:camt)    { SepaFileParser::File.parse('spec/fixtures/camt052/valid_example.xml') }
    let(:reports) { camt.reports }
    let(:ex_rpt)  { camt.reports[0] }

    specify { expect(reports).to all(be_kind_of(described_class)) }
    specify { expect(ex_rpt.electronic_sequence_number).to eq("130000005") }
    specify { expect(ex_rpt.identification).to eq("0352C5220131227110203") }
    specify { expect(ex_rpt.generation_date).to be_kind_of(Time) }
    specify { expect(ex_rpt.account).to be_kind_of(SepaFileParser::Account) }
    specify { expect(ex_rpt.entries).to be_kind_of(Array) }

    specify { expect(ex_rpt.opening_balance).to be_kind_of(SepaFileParser::AccountBalance) }
    specify { expect(ex_rpt.closing_balance).to be_kind_of(SepaFileParser::AccountBalance) }

    specify { expect(ex_rpt.from_date_time).to be_nil }
    specify { expect(ex_rpt.to_date_time).to be_nil }

    context 'Rpt/FrToDt' do
      let(:camt) { SepaFileParser::File.parse('spec/fixtures/camt052/valid_example_with_dates.xml') }

      specify { expect(ex_rpt.from_date_time).to be_kind_of(Time) }
      specify { expect(ex_rpt.from_date_time).to eq(Time.new(2013, 1, 1, 0, 0, 0)) }

      specify { expect(ex_rpt.to_date_time).to be_kind_of(Time) }
      specify { expect(ex_rpt.to_date_time).to eq(Time.new(2019, 8, 9, 0, 0, 0)) }
    end

    specify { expect(camt.xml_data).to_not be_nil }
  end

  context 'version 8' do
    let(:camt)    { SepaFileParser::File.parse('spec/fixtures/camt052/valid_example_v8.xml') }
    let(:reports) { camt.reports }
    let(:ex_rpt)  { camt.reports[0] }

    specify { expect(reports).to all(be_kind_of(described_class)) }
    specify { expect(ex_rpt.identification).to eq("20240306S0097334") }
    specify { expect(ex_rpt.generation_date).to be_kind_of(Time) }
    specify { expect(ex_rpt.account).to be_kind_of(SepaFileParser::Account) }
    specify { expect(ex_rpt.entries).to be_kind_of(Array) }

    specify { expect(ex_rpt.opening_balance).to be_kind_of(SepaFileParser::AccountBalance) }
    specify { expect(ex_rpt.closing_balance).to be_kind_of(SepaFileParser::AccountBalance) }

    specify { expect(ex_rpt.identification).to eq("20240306S0097334") }

    specify { expect(ex_rpt.from_date_time).to be_nil }
    specify { expect(ex_rpt.to_date_time).to be_nil }

    specify { expect(camt.xml_data).to_not be_nil }
  end

  context 'version 4' do
    let(:camt)    { SepaFileParser::File.parse('spec/fixtures/camt052/valid_example_v4.xml') }
    let(:ex_rpt)  { camt.reports[0] }
    let(:ex_tx)   { ex_rpt.entries[0].transactions[0] }

    specify { expect(camt.reports).to all(be_kind_of(described_class)) }
    specify { expect(ex_rpt.identification).to eq("R20251105101500-1") }
    specify { expect(ex_rpt.opening_balance.amount).to eq(BigDecimal("5000.00")) }
    specify { expect(ex_rpt.closing_balance.amount).to eq(BigDecimal("4897.00")) }
    specify { expect(ex_tx.name).to eq("Beispiel Software GmbH") }
    specify { expect(ex_tx.iban).to eq("CH3908704016075473007") }
  end

  context 'with an interim booked balance (ITBD) instead of a closing balance' do
    let(:camt)    { SepaFileParser::File.parse('spec/fixtures/camt052/valid_example_v8_interim_balance.xml') }
    let(:ex_rpt)  { camt.reports[0] }

    specify { expect(ex_rpt.opening_balance.amount).to eq(BigDecimal("5000.00")) }
    specify { expect(ex_rpt.closing_balance).to be_kind_of(SepaFileParser::AccountBalance) }
    specify { expect(ex_rpt.closing_balance.amount).to eq(BigDecimal("4897.00")) }
    specify { expect(ex_rpt.closing_balance.date).to eq(Date.new(2025, 11, 5)) }
  end
end
