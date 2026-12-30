# 防骗案例参考与来源索引

只链接 GitHub，固定到检查过的版本。上游的套路分析、示例和合成数据分开标注。下表短句是本项目的判断，不是原文，也不是完整案情。编号对应 [有来源的评测](meeting-risk-sourced.md)。运行 skill 不用访问这些链接。

| 来源 | 材料是什么 | 落到规则或用例 |
| --- | --- | --- |
| [HowToAvoidScams #157 饭托](https://github.com/QERSSD/HowToAvoidScams/blob/de1ad5a42ccecef42b5bb0eccc259f4de01b90db/book/07-%E6%83%85%E6%84%9F%E8%89%B2%E6%83%85%E9%99%B7%E9%98%B1.md#L496-L524) | 套路拆解，文末还列了相关报道入口，不是对一件饭托案的裁判记录。 | **S01**：表面让你选店，后来只接受超预算的店。提醒可以不约，不需要证明对方有提成。 |
| [HowToAvoidScams #210 事后威胁](https://github.com/QERSSD/HowToAvoidScams/blob/de1ad5a42ccecef42b5bb0eccc259f4de01b90db/book/07-%E6%83%85%E6%84%9F%E8%89%B2%E6%83%85%E9%99%B7%E9%98%B1.md#L567-L605) | 套路拆解，附相关报道入口；不把其假设当作性侵或敲诈的事实认定。 | **S02**：明确区分「表达不适或打算报告」和「威胁曝光以索款」，保留记录，不推断任何指控真假。 |
| [HowToAvoidScams #319 以约见为由索款](https://github.com/QERSSD/HowToAvoidScams/blob/de1ad5a42ccecef42b5bb0eccc259f4de01b90db/book/07-%E6%83%85%E6%84%9F%E8%89%B2%E6%83%85%E9%99%B7%E9%98%B1.md#L949-L971) | 套路拆解，附其他诈骗和技术滥用的报道入口。 | **S03**：只看付款条件及收款途径，不导入暗语词表，也不根据职业、措辞或穿着判人。 |
| [Scammer.skill：网恋投资示例](https://github.com/naxiaoduo/Scammer.skill/blob/935521f62fdd394bc222b67d313da2098b9b0862/scams/example_shazhu/tactic.md) | 分阶段示例，不是确认案情或统计数据。 | **S04–S05**：小额返款不能给下一笔背书；出现陌生渠道先收费才能追回款项，就停第二笔。拒绝上游按职业或聊天热度推断阶段的做法。 |
| [love-lies：合成对话生成说明](https://github.com/Offensive-AI-Lab/love-lies/blob/699f85b03e6a3ee765d10fa6ee418e581ffb07b1/dataset_generation/README.md) · [评测说明](https://github.com/Offensive-AI-Lab/love-lies/blob/699f85b03e6a3ee765d10fa6ee418e581ffb07b1/README.md) | 合成研究对话和评测说明，不是真实报案。 | **S06**：保留多日的普通互动和良性对照，直到第一次要求陌生平台入金才拦；按轮记录动作，不套用论文的检测成绩。 |

同一份公开报道可能出现在不同章节，也可能只相关而不是同类。这里保留回查入口，不把链接数当独立案例数，不将这些参考题称作真实案件复现，不引入上游数据、原话或代码。
