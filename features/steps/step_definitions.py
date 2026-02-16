from behave import given, when, then
from src.number_rounding import round_number



@given('the value of a number is "{number}"')
def number_vlaue(context, number):
    context.number = float(number)

@given('the number of decimal places is "{dec}"')
def dec_value(context, dec):
    context.dec = int(dec)

@when("I round the number")
def when_round_number(context):
    context.actual_answer = round_number(context.number, context.dec)

@then('the result should be "{expected_result:g}"')
def the_result_should_be(context, expected_result):
    assert context.actual_answer == expected_result, \
        f"Expected '{expected_result}', but got '{context.actual_answer}'"
