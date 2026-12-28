# frozen_string_literal: true

require "test_helper"

class TibetanTest < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::Tibetan::VERSION
  end

  def test_it_transliterates_tibetan
    assert_equal "bod", Tibetan.t("བོད་")
    assert_equal "skad", Tibetan.t("སྐད་")
    assert_equal "bod skad", Tibetan.t("བོད་སྐད་")
    # Sanskrit symbols
    assert_equal "shuddho`haṃ", Tibetan.t("ཤུདྡྷོ྅ཧཾ")
    assert_equal "shuddho`ha", Tibetan.t("ཤུདྡྷོ྅ཧ")

    # COMBINATIONS
    assert_equal "lo", Tibetan.t("ལོ")
    assert_equal "bu", Tibetan.t("བུ")
    assert_equal "re", Tibetan.t("རེ")
    assert_equal "ba", Tibetan.t("བ")
    assert_equal "mi", Tibetan.t("མི")
    assert_equal "tsho", Tibetan.t("ཚོ")
    assert_equal "du", Tibetan.t("དུ")
    assert_equal "ri", Tibetan.t("རི")
    assert_equal "jo", Tibetan.t("ཇོ")
    assert_equal "bo", Tibetan.t("བོ")
    assert_equal "de", Tibetan.t("དེ")
    assert_equal "su", Tibetan.t("སུ")
    assert_equal "'o", Tibetan.t("འོ")

    # Syllable Elements
    assert_equal "gya", Tibetan.t("གྱ")
    assert_equal "gyang", Tibetan.t("གྱང")

    # THE SHAD
    assert_equal "rta/", Tibetan.t("རྟ།")
    assert_equal "nor/", Tibetan.t("ནོར།")
    assert_equal "lug gsum/", Tibetan.t("ལུག་གསུམ།")
    assert_equal "ri mgo na nyal na dka'/", Tibetan.t("རི་མགོ་ན་ཉལ་ན་དཀའ།")
    assert_equal "gcig", Tibetan.t("གཅིག")

    assert_equal "bsal", Tibetan.t("བསལ་")
    assert_equal "spyir", Tibetan.t("སྤྱིར་")
    assert_equal "dmigs", Tibetan.t("དམིགས་")
    assert_equal "gros", Tibetan.t("གྲོས་")
    assert_equal "blang", Tibetan.t("བླང་")

    assert_equal "srid pa", Tibetan.t("སྲིད་པ་")
    assert_equal "'jigs med", Tibetan.t("འཇིགས་མེད་")
    assert_equal "dge 'dun", Tibetan.t("དགེ་འདུན་")
    assert_equal "tshogs chen", Tibetan.t("ཚོགས་ཆེན་")
    assert_equal "smon lam", Tibetan.t("སྨོན་ལམ་")

    assert_equal "dpal", Tibetan.t("དཔལ་")
    assert_equal "sgra", Tibetan.t("སྒྲ་")
    assert_equal "dbyangs", Tibetan.t("དབྱངས་")
    assert_equal "go la spyi'i rin thang /", Tibetan.t("གོ་ལ་སྤྱིའི་རིན་ཐང་།")

    assert_equal "ma'i", Tibetan.t("མའི་")
    assert_equal "nang chos dang kha che'i chos lugs/_tshad mtho/", Tibetan.t("ནང་ཆོས་དང་ཁ་ཆེའི་ཆོས་ལུགས། ཚད་མཐོ།")
    assert_equal "dge slong ma'i tshogs 'du'i gsung bshad phyoDa bsdoms/_nyin 1/", Tibetan.t("དགེ་སློང་མའི་ཚོགས་འདུའི་གསུང་བཤད་ཕྱོཌ་བསྡོམས། ཉིན་༡།")

    assert_equal "«sde bstan dkar chag»", Tibetan.t("«སྡེ་བསྟན་དཀར་ཆག»")
    assert_equal "[1]«pe»«snar»med/_[2]«snar»rim/", Tibetan.t("[༡]«པེ་»«སྣར་»མེད། [༢]«སྣར་»རིམ།")
    assert_equal "[5]«pe»«snar»dka' ba/_[6]«pe»«snar»-yang /", Tibetan.t("[༥]«པེ་»«སྣར་»དཀའ་བ། [༦]«པེ་»«སྣར་»-ཡང་།")

    # Exceptions
    assert_equal "g.yas", Tibetan.t("གཡས་")
    assert_equal "g.yon", Tibetan.t("གཡོན་")
  end

  def test_it_transliterates_punctuation
    assert_equal "_", Tibetan.t(" ")
    # 1. the syllabic boundary marker is represented by a hyphen in proper names and by a space in other words
    assert_equal " ", Tibetan.t("་")
    assert_equal "yang /", Tibetan.t("ཡང\u0F0C།")
    # 2. Transcribe a centered point ( ・) indicating a space with a space.
    assert_equal " ", Tibetan.t("・")
    assert_equal "'ba' bsdhod bhas brtsams/", Tibetan.t("འབའ・བསྡྷོད་བྷས་བརྩམས།")
    # 3. Transcribe angle brackets (guillemets) (《 ... 》) used in the manner of quotation marks (“ ... ”) as quotation marks.
    assert_equal "\"bod skad\"", Tibetan.t("《བོད་སྐད་》")
  end

  def test_it_transliterates_numbers
    assert_equal "0 1 2 3 4 5 6 7 8 9", Tibetan.t("༠་༡་༢་༣་༤་༥་༦་༧་༨་༩")
  end

  def test_it_transliterates_half_numbers
    assert_equal "0.5 1.5 2.5 3.5 4.5 5.5 6.5 7.5 8.5 9.5", Tibetan.t("༪་༫་༬་༭་༮་༯་༰་༱་༲་༳")
  end

  def test_edge_cases
    assert_equal "", Tibetan.t(nil)
    assert_equal "", Tibetan.t("")
    assert_equal "hello_world_123", Tibetan.t("hello world 123")
    assert_equal "bod (Tibet)", Tibetan.t("བོད་(Tibet)")
    assert_equal "bod_(Tibet)", Tibetan.t("བོད (Tibet)")
  end

  def test_cli_argument
    out, status = Open3.capture2("bundle exec exe/tibetan 'བོད་སྐད་'")

    assert_predicate status, :success?
    assert_equal "bod skad\n", out
  end

  def test_cli_stdin
    out, status = Open3.capture2("bundle exec exe/tibetan", stdin_data: "བོད་སྐད་\n")

    assert_predicate status, :success?
    assert_equal "bod skad\n", out
  end

  def test_cli_version
    out, status = Open3.capture2("bundle exec exe/tibetan --version")

    assert_predicate status, :success?
    assert_equal "tibetan #{Tibetan::VERSION}\n", out
  end
end
