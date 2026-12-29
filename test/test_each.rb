require 'minitest/autorun'
require_relative '../lib/kd_tree.rb'

class EachTests < Minitest::Test
  def test_empty_tree
    tree = Kd::Tree.new
    assert_instance_of Enumerator, tree.each
    assert_empty tree.to_a
    assert_same tree, tree.each { flunk 'unexpected value' }
  end

  def test_each_visits_both_branches_and_retains_duplicate_values
    tree = Kd::Tree.new
    tree.insert [0, 0], :root
    tree.insert [-1, 1], :child
    tree.insert [1, 1], :child

    assert_equal [:root, :child, :child], tree.each.to_a
    assert_equal 2, tree.count(:child)
    assert_equal %w[root child child], tree.map(&:to_s)
  end
end
