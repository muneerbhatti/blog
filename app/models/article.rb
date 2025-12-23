class Article < ApplicationRecord
  validates :text, presence: true
  validate :text_must_be_word

  private

  def text_must_be_word
    return if text.blank?

    if text.split.size < 3
      errors.add(:text, "must contain at least 3 words")
    end
  end
end
