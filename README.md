# Calculator for Nelson

A desktop calculator for Nelson, inspired by the TI-92. It works with the mouse
or the keyboard. The window fits the screen size and keeps the current session.

It requires Nelson 2.0.0 or later. Symbolic calculations also need Python with
SymPy.

## Getting started

Clone the repository, then load the toolbox and open the calculator from Nelson:

```nelson
run('path/to/calculator/loader.m')
Ti()
```

Type an expression on the home screen and press ENTER:

```text
2 + 3 * 4
sin(30)
factor(x^2 - 1, x)
6 * 7 -> answer
```

Previous results and stored variables remain available during the session. Use
the MODE and APPS menus to change the settings and to open an application.

## Functions

`Ti` opens the calculator. The following functions are also available from
Nelson, with the same names as in the calculator: `avgRC`, `exp4list`, `part`,
`when`, `tmpCnv`, `SendCalc`, `SendChat` and `GetCalc`.

The other functions are in the `calculator` namespace, for example
`calculator.Trig`.

## Tests

To check the installation without showing the window:

```nelson
fig = Ti('Visible', 'off');
close(fig)
```

To run a test file:

```nelson
test_run('path/to/calculator/tests/test_Ti_engine.m')
```

## Limitations

Machine code execution, installable applications and units written inside
expressions are not supported. The calculator displays an error message and you
can continue to use it. Unit conversions are available in the Unit Conversion
application, and `tmpCnv` converts temperatures.

## License

LGPL-3.0-or-later. See [LICENSE](LICENSE).
