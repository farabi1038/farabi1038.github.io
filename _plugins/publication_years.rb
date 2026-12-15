require 'jekyll/scholar'

module Jekyll
  class PublicationYearsTag < Liquid::Tag
    include Jekyll::Scholar::Utilities

    def initialize(tag_name, arguments, tokens)
      super
      @config = Jekyll::Scholar.defaults.dup
      optparse(arguments)
    end

    def render(context)
      set_context_to context
      update_dependency_tree
      context['publication_years'] = entries.map { |entry| entry[:year].to_s }.reject(&:empty?).uniq.sort.reverse
      ''
    end
  end
end

Liquid::Template.register_tag('publication_years', Jekyll::PublicationYearsTag)
