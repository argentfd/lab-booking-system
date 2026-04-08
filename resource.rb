class Resource
  attr_reader :id, :name, :category
  attr_accessor :booked

  def initialize(id, name, category)
    @id = id
    @name = name
    @category = category
    @booked = false
  end

  def available?
    @booked == false
  end
end