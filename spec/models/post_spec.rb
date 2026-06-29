require "rails_helper"

RSpec.describe Post, type: :model do
  describe "validations" do
    it "is valid with a title" do
      expect(Post.new(title: "Hello")).to be_valid
    end

    it "is invalid without a title" do
      post = Post.new(title: "")
      expect(post).not_to be_valid
      expect(post.errors[:title]).to include("can't be blank")
    end
  end

  describe ".published" do
    it "returns only published posts" do
      published = Post.create!(title: "Live", published: true)
      Post.create!(title: "Draft", published: false)

      expect(Post.published).to contain_exactly(published)
    end
  end
end
