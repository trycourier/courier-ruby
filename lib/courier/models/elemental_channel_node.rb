# frozen_string_literal: true

module Courier
  module Models
    class ElementalChannelNode < Courier::Models::ElementalBaseNode
      # @!attribute channel
      #   The channel the contents of this element should be applied to. Can be `email`,
      #   `push`, `direct_message`, `sms` or a provider such as slack
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute elements
      #   An array of elements to apply to the channel. If `raw` has not been specified,
      #   `elements` is `required`. Channel elements cannot nest, so these are any node
      #   except another channel block.
      #
      #   @return [Array<Courier::Models::ElementalNodeNonChannel::UnionMember0, Courier::Models::ElementalNodeNonChannel::UnionMember1, Courier::Models::ElementalNodeNonChannel::UnionMember2, Courier::Models::ElementalNodeNonChannel::UnionMember3, Courier::Models::ElementalNodeNonChannel::UnionMember4, Courier::Models::ElementalNodeNonChannel::UnionMember5, Courier::Models::ElementalNodeNonChannel::UnionMember6, Courier::Models::ElementalNodeNonChannel::UnionMember7>, nil]
      optional :elements,
               -> { Courier::Internal::Type::ArrayOf[union: Courier::ElementalNodeNonChannel] },
               nil?: true

      # @!attribute font_family
      #   Email only. The CSS `font-family` stack for the rendered email, such as
      #   `Roboto, Arial, sans-serif`. Google Fonts are loaded automatically. Defaults to
      #   `Helvetica, Arial, sans-serif`.
      #
      #   @return [String, nil]
      optional :font_family, String, nil?: true

      # @!attribute font_size
      #   Email only. Document-level base font size (CSS px, e.g. `16px`) for body content
      #   — text, quote, list and action button labels. Heading styles (`h1`/`h2`/`h3`)
      #   and `subtext` keep their preset sizes.
      #
      #   @return [String, nil]
      optional :font_size, String, nil?: true

      # @!attribute line_height
      #   Email only. Document-level line height (CSS px or unitless multiplier, e.g.
      #   `24px` or `1.5`) applied to all body content unless overridden per block.
      #
      #   @return [String, nil]
      optional :line_height, String, nil?: true

      # @!attribute locales
      #   Region specific content. See
      #   [locales docs](https://www.courier.com/docs/platform/content/elemental/locales/)
      #   for more details.
      #
      #   @return [Hash{Symbol=>Courier::Models::LocaleItem}, nil]
      optional :locales, -> { Courier::Internal::Type::HashOf[Courier::LocaleItem] }, nil?: true

      # @!attribute padding
      #   Email only. Document-level body padding applied once around the email body, as a
      #   CSS px shorthand (1–4 values), e.g. `48px 64px`.
      #
      #   @return [String, nil]
      optional :padding, String, nil?: true

      # @!attribute raw
      #   Raw data to apply to the channel. If `elements` has not been specified, `raw` is
      #   required.
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :raw, Courier::Internal::Type::HashOf[Courier::Internal::Type::Unknown], nil?: true

      # @!method initialize(channel: nil, elements: nil, font_family: nil, font_size: nil, line_height: nil, locales: nil, padding: nil, raw: nil)
      #   Some parameter documentations has been truncated, see
      #   {Courier::Models::ElementalChannelNode} for more details.
      #
      #   The channel element allows a notification to be customized based on which
      #   channel it is sent through. For example, you may want to display a detailed
      #   message when the notification is sent through email, and a more concise message
      #   in a push notification. Channel elements are only valid as top-level elements;
      #   you cannot nest channel elements. If there is a channel element specified at the
      #   top-level of the document, all sibling elements must be channel elements. Note:
      #   As an alternative, most elements support a `channel` property. Which allows you
      #   to selectively display an individual element on a per channel basis. See the
      #   [control flow docs](https://www.courier.com/docs/platform/content/elemental/control-flow/)
      #   for more details.
      #
      #   @param channel [String] The channel the contents of this element should be applied to. Can be `email`, `
      #
      #   @param elements [Array<Courier::Models::ElementalNodeNonChannel::UnionMember0, Courier::Models::ElementalNodeNonChannel::UnionMember1, Courier::Models::ElementalNodeNonChannel::UnionMember2, Courier::Models::ElementalNodeNonChannel::UnionMember3, Courier::Models::ElementalNodeNonChannel::UnionMember4, Courier::Models::ElementalNodeNonChannel::UnionMember5, Courier::Models::ElementalNodeNonChannel::UnionMember6, Courier::Models::ElementalNodeNonChannel::UnionMember7>, nil] An array of elements to apply to the channel. If `raw` has not been
      #
      #   @param font_family [String, nil] Email only. The CSS `font-family` stack for the rendered email, such as `Roboto,
      #
      #   @param font_size [String, nil] Email only. Document-level base font size (CSS px, e.g. `16px`) for body content
      #
      #   @param line_height [String, nil] Email only. Document-level line height (CSS px or unitless multiplier, e.g. `24p
      #
      #   @param locales [Hash{Symbol=>Courier::Models::LocaleItem}, nil] Region specific content. See [locales docs](https://www.courier.com/docs/platfor
      #
      #   @param padding [String, nil] Email only. Document-level body padding applied once around the email body, as a
      #
      #   @param raw [Hash{Symbol=>Object}, nil] Raw data to apply to the channel. If `elements` has not been specified, `raw` is
    end
  end
end
