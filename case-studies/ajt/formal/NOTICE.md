# Source and attribution

`Task/Basic.lean` derives from the statement file of the TCSExam
Alon–Jaeger–Tarsi task by the TCSExam contributors, copyright 2026. It is
distributed under Apache-2.0. The definition and instance bodies are preserved.
The two benchmark proof slots were removed and a change notice was added. See
[the original statement](https://github.com/MoonshotAI/TCSExam/blob/f0518c357211fd0a1bfec2c6d90f0bc24836b5c3/tasks/open/alon-jaeger-tarsi/environment/app/Task/Basic.lean),
[upstream NOTICE](https://github.com/MoonshotAI/TCSExam/blob/f0518c357211fd0a1bfec2c6d90f0bc24836b5c3/NOTICE)
and [the enclosed license](LICENSE-TCSEXAM).

The other `Task/*.lean` proof modules come from the MathRSI AJT research run.
The `Twelve/*.lean` modules and `Twelve.lean` come from the subsequent
dimension-twelve AJT research run. The audit files are separate, direct callers
of those proofs. The `Thirteen/*.lean` modules and the two `Audit13*.lean`
callers come from the subsequent colleague research package supplied on
2 December 2026. They retain the explicit weight-seven hypothesis of that
package; the provenance comment in `OrdinarySeven.lean` was adapted to the
portable public layout. The upstream
TCSExam license covers the reused task statement. Any terms for the research
contributions are supplied separately by the distributing project.
Lean and Mathlib are fetched as external dependencies under their own licenses.
