require "test_helper"

class BigSkillsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @big_skill = big_skills(:one)
  end

  test "should get index" do
    get big_skills_url
    assert_response :success
  end

  test "should get new" do
    get new_big_skill_url
    assert_response :success
  end

  test "should create big_skill" do
    assert_difference("BigSkill.count") do
      post big_skills_url, params: { big_skill: { icon_class_css: @big_skill.icon_class_css, name: @big_skill.name } }
    end

    assert_redirected_to big_skill_url(BigSkill.last)
  end

  test "should show big_skill" do
    get big_skill_url(@big_skill)
    assert_response :success
  end

  test "should get edit" do
    get edit_big_skill_url(@big_skill)
    assert_response :success
  end

  test "should update big_skill" do
    patch big_skill_url(@big_skill), params: { big_skill: { icon_class_css: @big_skill.icon_class_css, name: @big_skill.name } }
    assert_redirected_to big_skill_url(@big_skill)
  end

  test "should destroy big_skill" do
    assert_difference("BigSkill.count", -1) do
      delete big_skill_url(@big_skill)
    end

    assert_redirected_to big_skills_url
  end
end
