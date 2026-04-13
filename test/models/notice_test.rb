require "test_helper"

class NoticeTest < ActiveSupport::TestCase

  def valid_notice(overrides = {})
    Notice.new({
      title:       "Test Title",
      body:        "Test body content.",
      author_name: "Test Author",
      category:    "General",
      pinned:      false
    }.merge(overrides))
  end

  # ── Validation Tests ──────────────────────────────────────

  test "is valid with all required fields" do
    assert valid_notice.valid?
  end

  test "is invalid without a title" do
    notice = valid_notice(title: "")
    assert_not notice.valid?
    assert_includes notice.errors[:title], "can't be blank"
  end

  test "is invalid with title over 100 characters" do
    notice = valid_notice(title: "a" * 101)
    assert_not notice.valid?
  end

  test "is invalid without a body" do
    notice = valid_notice(body: "")
    assert_not notice.valid?
    assert_includes notice.errors[:body], "can't be blank"
  end

  test "is invalid with body over 500 characters" do
    notice = valid_notice(body: "b" * 501)
    assert_not notice.valid?
  end

  test "is invalid without author_name" do
    notice = valid_notice(author_name: "")
    assert_not notice.valid?
  end

  test "is invalid with an unknown category" do
    notice = valid_notice(category: "Spam")
    assert_not notice.valid?
    assert_includes notice.errors[:category], "is not included in the list"
  end

  test "is valid for each allowed category" do
    Notice::CATEGORIES.each do |cat|
      assert valid_notice(category: cat).valid?, "Expected '#{cat}' to be valid"
    end
  end

  # ── Scope Tests ───────────────────────────────────────────

  test "ordered scope puts pinned notices first" do
    Notice.destroy_all
    unpinned = Notice.create!(
      title: "Unpinned", body: "Body", author_name: "Author",
      category: "General", pinned: false
    )
    pinned = Notice.create!(
      title: "Pinned", body: "Body", author_name: "Author",
      category: "General", pinned: true
    )
    assert_equal pinned.id, Notice.ordered.first.id
  end

  test "by_category scope filters correctly" do
    Notice.destroy_all
    Notice.create!(
      title: "Job Post", body: "Body", author_name: "Author",
      category: "Job", pinned: false
    )
    Notice.create!(
      title: "Event Post", body: "Body", author_name: "Author",
      category: "Event", pinned: false
    )
    results = Notice.by_category("Job")
    assert_equal 1, results.count
    assert_equal "Job", results.first.category
  end

  test "by_category returns all notices when blank" do
    Notice.destroy_all
    2.times do |i|
      Notice.create!(
        title: "Notice #{i}", body: "Body", author_name: "Author",
        category: "General", pinned: false
      )
    end
    assert_equal 2, Notice.by_category("").count
  end

end