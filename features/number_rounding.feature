Feature: Rounding a Number
As a user
I want to round a number to a specific decimal place
To perform more accurate calculations

Scenario Outline: 
Given the value of a number is "<number>"
And the number of decimal places is "<dec>"
When I round the number
Then the result should be "<result>"

Examples:
| number | dec | result |
| 3.7 | 0 | 4 |
| 3.2 | 0 | 3 |
| 3.45 | 1 | 3.5 |
| 3.456 | 2 | 3.46 |
| 3.5 | 0 | 4 |
| -3.7 | 0 | -4 |
| -3.2 | 0 | -3 |
| 1234567.89 | 1 | 1234567.9 |
| 0.000123 | 5 | 0.00012 |