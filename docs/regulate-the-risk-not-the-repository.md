# Regulate the risk, not the repository

## The case for a community pathway for open medical-device software

> **Status:** Policy argument and regulatory research, current to 23 July 2026. This is not legal advice. Medical-device qualification and the applicable route depend on the product, intended purpose, jurisdiction and facts.

Regulation should make the safer thing easier.

In one corner of medical-device regulation, it can do the opposite.

Imagine that twenty NHS Trust laboratories need the same patient-specific calculation. Each could create its own Excel workbook, keep it inside its own legal entity and potentially use the health institution exemption if it met the route's conditions. The result may be twenty implementations of the same clinical logic, each with its own formulas, defects, test gaps and change history. A workbook can be copied, renamed, emailed and edited without creating a reliable shared version, public technical record or common safety signal.

Now imagine replacing those workbooks with one reusable implementation: open source, independently reviewable, tested against published clinical examples, released in immutable versions and supported by a shared hazard log and incident process. Once that implementation is supplied across the boundary between Trusts, the health institution route will normally cease to be available. In Great Britain, supplying it free of charge does not avoid "placing on the market". Full medical-device obligations may follow.

The intrinsic hazard in the clinical calculation has not necessarily increased. Its visibility, testability and capacity for shared learning have improved. A widely reused implementation can also propagate one defect much further, which is why common evidence, release control and surveillance matter. The immediate regulatory threshold that changed, however, is the legal entity boundary.

This does not make open source intrinsically safe, and it does not mean that every local spreadsheet is unsafe. Crossing an institutional boundary creates real additional risks: wider exposure, more varied operating environments and less direct control by the original team. The policy question is whether the resulting step-change in obligations remains proportionate when common controls, traceability and surveillance could reduce total system risk more effectively than repeated local manufacture.

## What the rules actually say

The legal position is more qualified than the shorthand "anything not on the market is exempt".

### A spreadsheet can be a medical device

Microsoft Excel is a general-purpose application, not normally a medical device. A particular workbook can nevertheless be medical-device software when its intended purpose and functionality bring it within the relevant definition.

The MHRA's [guidance on stand-alone medical-device software](https://www.gov.uk/government/publications/medical-devices-software-applications-apps) expressly discusses functional documents, macros and spreadsheets. It gives an Excel workbook calculating glomerular filtration rate as an example and says that a spreadsheet with a specific clinical intended purpose using functions, macros or Visual Basic could be a device. The same guidance says that freeware, open-source software and uncompiled software supplied with installation information may be in scope, and that the rules apply to all methods of software distribution.

Qualification remains purpose-specific. A static reference table, an administrative workbook and a patient-specific dose calculator are not automatically treated alike. A disclaimer cannot reliably turn software with an evidenced medical intended purpose into a non-device.

### Great Britain has a health institution route, but it is constrained

In Great Britain, the [Medical Devices Regulations 2002](https://www.legislation.gov.uk/uksi/2002/618/contents) govern both placing a device on the market and putting one into service. The definition of "putting into service" includes first making a device available to a final user for professional medical analysis without marketing. The legal mechanism is therefore not simply that an unmarketed device falls outside regulation.

For in vitro diagnostic medical devices, [regulation 33](https://www.legislation.gov.uk/uksi/2002/618/regulation/33) provides the statutory health institution route. The MHRA's 2026 [general guidance on the health institution exemption](https://www.gov.uk/government/publications/health-institution-exemption-for-general-medical-devices/general-information-on-the-health-institution-exemption) summarises its two central boundaries:

- the device must be used on the premises of the health institution that manufactured it, or in the immediate vicinity;
- the device must not be transferred to another legal entity.

The position for general medical devices, including general medical-device software, is unusually untidy. The MHRA states that the current regulations do not contain the equivalent exemption, but that longstanding MHRA practice permits health institutions to use the route if they meet the conditions and follow the agency's guidance while future regulations are developed. That is regulator policy, not a matching express statutory provision.

The MHRA's [illustrative examples](https://www.gov.uk/government/publications/health-institution-exemption-for-general-medical-devices/illustrative-examples) make the software boundary concrete. An antibiotic dosage calculator developed and used by professionals inside the same NHS Trust and on its premises can use the health institution route. Software developed by a hospital but used by an external organisation sharing the same premises cannot, because it has crossed into another legal entity.

Separate NHS Trusts are ordinarily separate legal entities. According to the MHRA, a transfer includes sale, loan, hire, lease, gift or any other legal transfer. Paid and free transfers are both included. The definition of "placing on the market" in [regulation 2](https://www.legislation.gov.uk/uksi/2002/618/regulation/2) likewise covers first making a device available "in return for payment or free of charge" with a view to distribution or use.

It is therefore too strong to say that a reusable open-source device is legally impossible. It can take the full applicable conformity-assessment and market route. The burden varies with qualification and classification, and some lower-risk devices do not require third-party conformity assessment. Even then, the route requires an enduring legal manufacturer and the applicable quality, technical documentation, registration, surveillance and reporting work. A clinical community project may lack the resources or legal home for those duties while multiple institutions continue making separate local versions.

### The health institution route is not permission to ignore safety

The exemption is a reduced regulatory route, not a declaration that anything made inside a hospital is safe.

The MHRA's 2026 [leading practice guidance](https://www.gov.uk/government/publications/health-institution-exemption-for-general-medical-devices/leading-practice-guidelines) calls for market scanning, an appropriate quality management system, evidence against relevant essential requirements, technical documentation, lifecycle records, a public declaration, post-market surveillance, corrective action and adverse-incident reporting. It advises use of the route only where no equivalent marketed device meets the target group's specific needs or required performance.

An unversioned and unreviewed clinical workbook with no technical documentation, risk management or monitoring is not what that guidance describes. If such workbooks are in use, the problem is not that the exemption positively authorises poor practice. The problem is that hidden local software is difficult to identify, inspect and regulate consistently, and that the regulatory structure discourages replacing many hidden implementations with one visible shared implementation.

### Northern Ireland follows a different regime

Northern Ireland applies the EU Medical Devices Regulation and In Vitro Diagnostic Medical Devices Regulation under the Windsor Framework. Article 5(5) of the [EU MDR](https://eur-lex.europa.eu/eli/reg/2017/745/2025-01-10/eng) and [EU IVDR](https://eur-lex.europa.eu/eli/reg/2017/746/2025-01-10/eng) provides a conditional route for devices manufactured and used within health institutions.

That route also prohibits transfer to another legal entity and does not apply to industrial-scale manufacture. It retains substantive conditions including applicable general safety and performance requirements, a quality management system, documentation, review of clinical use and corrective action. "Free" is not by itself an exemption: the EU definition of making available refers to supply in the course of a commercial activity, whether in return for payment or free of charge, and the commercial-activity question is fact-specific.

The current EU rules therefore present a similar inter-institution boundary. Reform is already being considered. The European Commission's December 2025 [proposal to amend the MDR and IVDR](https://www.europarl.europa.eu/RegData/docs_autres_institutions/commission_europeenne/com/2025/1023/COM_COM(2025)1023_EN.pdf) would permit transfer of an in-house device to another health institution where justified in the interest of public health, patient health or patient safety. As at 23 July 2026, the proposal is [awaiting a European Parliament committee decision](https://oeil.europarl.europa.eu/oeil/en/procedure-file?reference=2025/0404(COD)); it is not law. The MHRA also says it is exploring GB changes to allow transfers between legal entities under a future health institution framework.

## DCB0129 and DCB0160 do not share the market exemption

For health IT used in England, medical-device regulation is not the only safety regime.

[DCB0129](../upstream/dcb0129/specification.md) concerns clinical risk management by organisations developing or modifying Health IT Systems. It defines a Health IT System as a product providing electronic information for health or social care purposes, including software. Its definition of manufacturer includes an organisation responsible for design or adaptation before the system is placed on the market **and/or put into service**. The [implementation guidance](../upstream/dcb0129/implementation-guidance.md) expressly includes internally developed software and uses "manufacturer" broadly for providers, integrators, suppliers, developers and vendors.

[DCB0160](../upstream/dcb0160/specification.md) concerns the health organisation deploying, using, maintaining or decommissioning the Health IT System. One NHS Trust can therefore hold both roles: manufacturer of its in-house workbook for DCB0129 and deploying organisation for DCB0160.

Not every workbook is automatically within DCB scope. The current applicability guide asks whether the product is a digital product used for health or adult social care and whether it influences, supports or manages direct care in real or near-real time. A patient-specific laboratory calculation used to produce or interpret a result is likely to meet those tests; a workbook used only for aggregate statistics, research or service planning may not.

The current NHS England [step-by-step applicability guidance](https://digital.nhs.uk/services/clinical-safety/applicability-of-dcb-0129-and-dcb-0160/step-by-step-guidance) is explicit that an in-house digital product qualifying as a medical device but not subject to the UK Medical Devices Regulations can still fall within DCB0129 and DCB0160.

The legal force needs precise wording. The 2018 [DCB0129](../upstream/dcb0129/information-standards-notice.md) and [DCB0160](../upstream/dcb0160/information-standards-notice.md) notices say that organisations "must comply", and NHS England continues to describe the standards as mandatory. However, [transitional regulation 3](https://www.legislation.gov.uk/uksi/2025/807/regulation/3/made) preserves the pre-7 July 2025 section 250 regime for standards that were already in effect. Under the [saved section 250(6)](https://www.legislation.gov.uk/ukpga/2012/7/section/250/2025-07-06), the listed English bodies must "have regard to" an information standard; those existing standards do not move automatically into the newer direct statutory "must comply" duty. Contracts and commissioning arrangements may impose additional conformance requirements. This distinction needs legal clarification, but it does not create an in-house spreadsheet exemption: a Trust should be able to evidence how it has had regard to each applicable standard and met any separate contractual requirement.

The practical answer is:

| Question | Answer |
|---|---|
| Is every clinical spreadsheet a medical device? | No. Intended purpose and functionality determine qualification. |
| Can a qualifying device made and used inside one institution use a reduced route? | Potentially, if all conditions are met. GB and NI rules differ. |
| Does non-commercial or free distribution automatically avoid device regulation? | No. In GB, free supply is expressly included. In NI, non-commerciality does not settle the fact-specific commercial-activity question. |
| Can the same health institution route normally cover supply from one Trust to another? | No. Transfer between legal entities is the central barrier. |
| Does the device route exempt an English Trust's workbook from DCB0129 or DCB0160? | No. For these pre-7 July 2025 standards, the saved statutory duty is to have regard to each applicable standard; contractual or operational requirements may additionally require conformance. A Trust developing and deploying a qualifying workbook may occupy both DCB roles. |
| Do DCB0129 and DCB0160 apply across the whole UK? | No. They are English information standards, although their practices may be adopted elsewhere. |

## What is known about incidents

The plausible risk is easy to describe: wrong formulas, stale reference values, broken cell ranges, sorting errors, hidden columns, unit mismatches, accidental edits, macros disabled by security policy, uncontrolled copies and outputs attributed to the wrong patient. That plausibility is not evidence that a particular incident occurred.

The public UK evidence located for this research is thinner than the concern warrants.

### The COVID-19 Excel limit

In 2020, an automated Public Health England process loaded positive test results into old-format Excel templates. The `.xls` row limit caused records to be omitted. PHE's [official statement](https://www.gov.uk/government/news/phe-statement-on-delayed-reporting-of-covid-19-cases) recorded 15,841 delayed cases; the [BBC reported the Excel mechanism](https://www.bbc.co.uk/news/technology-54423988). This did not prevent people receiving their own results, but it delayed transfer into reporting and contact tracing.

A subsequent peer-reviewed [observational study](https://pmc.ncbi.nlm.nih.gov/articles/PMC10583033/) found an average three-day contact-tracing delay and some evidence of increased transmission to non-household contacts. It did not find a significant increase in hospitalisation or mortality. This was a public-health data pipeline, not an in-house medical-device calculation, so it is evidence of spreadsheet-related health-system risk rather than proof of the specific regulatory problem argued here.

### Local configuration and missing safety assurance

The Healthcare Safety Investigation Branch's [investigation of weight-based medication errors in children](https://www.hssib.org.uk/patient-safety-investigations/weight-based-medication-errors-in-children/investigation-report/) examined a four-year-old who received ten times the intended dalteparin dose on five occasions. A subsequent scan showed a new brain bleed. The error involved a commercially supplied electronic prescribing system, manual calculation, local configuration, user interaction and failed checks, not an Excel workbook.

Its relevance is direct but narrower: HSIB found that local configuration can introduce variable risks, local digital clinical safety governance was limited, and safety cases were absent. It recommended stronger promotion and assurance of organisational digital clinical safety duties. It demonstrates that purchase of a commercial system does not remove local safety responsibility, just as in-house status does not remove it.

### The absence of a public case series is not evidence of absence

This search did not identify a clear, public UK investigation establishing patient harm caused by a locally developed laboratory calculation spreadsheet. We should not turn that gap into a claim that such harm is common.

This research also does not yet estimate how many qualifying local tools exist, how often regulation has prevented inter-Trust reuse, or the incremental cost of taking a shared tool through the ordinary market route. The duplication problem is credible and testable, but its prevalence and cost remain research questions.

There are good reasons to investigate further. Spreadsheet involvement is rarely a structured field in incident systems. Relevant events may sit in Trust patient-safety systems, pathology quality-management systems, nonconformance records, corrective and preventive action records, or medical-device vigilance data. They may be described by the clinical consequence rather than by the tool that contributed.

The MHRA itself stated in its 2022 [response on software as a medical device](https://www.gov.uk/government/consultations/consultation-on-the-future-regulation-of-medical-devices-in-the-united-kingdom/outcome/chapter-10-software-as-a-medical-device) that the weak safety signal it received did not represent a lack of software incidents, but a lack of reporting. The right response is a structured call for evidence, not a stronger unsupported assertion. A proposed method and copyable request are in [Finding hidden clinical spreadsheet incidents](./foi-clinical-spreadsheet-incidents.md).

## The reform we should ask for

The answer is not an unregulated "open-source exemption". Open licensing does not provide clinical validation, competent maintenance, security response, surveillance or accountability. A public repository can contain dangerous software as easily as a shared drive can contain a dangerous workbook.

The better answer is a **community device pathway**: a proportionate regulatory route designed for reusable, transparently governed devices developed for public benefit and shared between health institutions.

This would be a change in regulatory route, not a softer name for the ordinary route and not an escape from accountability. Crossing a legal-entity boundary would no longer automatically exclude a device from a health institution-style pathway where a named steward, common evidence, controlled adoption and shared surveillance satisfy defined conditions. The common core would receive one risk-proportionate review and registration that participating institutions could reuse, supported by reduced fees or public regulatory funding. Each adopter would still register its deployment and complete local assurance. Eligibility should turn on governance, transparency, evidence and public benefit, not merely on whether the project makes a profit.

Reuse concentrates risk as well as assurance. A mistaken clinical constant, compromised dependency, unsafe release or failed steward could affect every adopter, while publication of source code does not guarantee competent review. Entry to the pathway should therefore require independent validation, a deployment register, staged rollout, rapid rollback, provenance controls and a funded continuity or safe-withdrawal plan.

Such a pathway should have the following properties:

1. **A named accountable steward.** Every release needs an identifiable legal manufacturer or equivalent accountable body. "The community" cannot be the final answer to responsibility.
2. **One reusable core evidence set.** Participating institutions should be able to rely on a common intended purpose, risk-management file, technical documentation, clinical or performance evaluation, test evidence and release record instead of recreating the same manufacturer evidence independently. Evidence is reusable only within declared boundaries for purpose, population, inputs, assay or analyser where relevant, configuration, integration and version; each adopter must document applicability and gaps.
3. **Local deployment assurance remains local.** Shared manufacturer evidence should support, not replace, DCB0160 work on configuration, integrations, users, workflow, training, fallback, transferred controls and local residual risk.
4. **Risk-proportionate independent scrutiny.** Assessment should follow clinical risk, scale, novelty and change, not whether money changed hands or code crossed an organisational boundary. Higher-risk devices still require correspondingly stronger evidence and review.
5. **Radical traceability.** Public declarations, immutable versions, reproducible builds, test vectors, known limitations, dependency records, supported configurations and change histories should make it possible to know exactly what was used where.
6. **Federated post-market surveillance.** Adopters should report incidents and performance signals into one shared process so that a defect found in one institution can protect patients in every institution. Safety notices and corrective releases should reach every known deployment.
7. **Controlled modification and forks.** Local changes affecting clinical behaviour need change control, validation and a clear allocation of manufacturer responsibility. Open source should enable inspection and improvement without allowing an unreviewed fork to inherit assurance it no longer deserves.
8. **Safe transfer between institutions.** Governed sharing should be allowed where the common evidence, recipient controls and public-interest case are demonstrably stronger than repeated isolated manufacture.

The regulatory system should also make early advice affordable and accessible to non-profit collaborations. A route that exists only for organisations able to purchase specialist regulatory capacity will continue to select for either commercial consolidation or local invisibility.

## Why this could improve safety and reduce cost

Twenty private spreadsheets require twenty teams to discover the same edge cases, interpret the same source literature, maintain the same constants and notice the same defects. In practice, some will do this well and some will not. Tool-specific learning is fragmented and defects are difficult to aggregate reliably.

A well-governed shared implementation can concentrate expertise. Clinical scientists can review the clinical model. Software engineers can test the implementation. Clinical Safety Officers can trace hazards to controls. Researchers can reproduce results. Deploying organisations can examine exactly what changed between releases. Regulators can observe one coherent safety signal instead of trying to infer a pattern across unnamed local files.

That is not merely an efficiency argument. Avoided duplication can be converted into better tests, stronger evidence, faster correction and wider access to high-quality tools. Open development also allows lower-resource health systems to inspect and adapt software rather than repeatedly buy opaque implementations or rebuild them from scratch, provided that adaptation remains subject to appropriate local regulation and safety assurance.

These benefits are hypotheses to test, not savings already demonstrated by this research. The proper comparison is not a certified commercial product against a hobby project. The realistic options include an ordinary market route led by a commercial or publicly funded manufacturer, a governed community pathway, or an unknown number of local implementations. Regulation should support the option that produces the strongest proportionate safety system for the use case.

## A narrow and achievable first step

The MHRA has already acknowledged that inter-institution sharing is important and says it is exploring changes. The EU proposal demonstrates that transfer between health institutions can be contemplated without abandoning the conditions around quality, evidence and surveillance.

A pre-reform pilot cannot waive the existing law. It could use a publicly funded body as the legal manufacturer of a specific software use case under the ordinary market route, with MHRA advice confirming its intended purpose and classification, while testing the shared technical and deployment evidence model across several NHS legal entities. Testing the alternative transfer pathway itself would require enacted regulations.

The pilot should publish its protocol and decision rules in advance. Measures should include defects per deployed release, time to detection and correction, rollback performance, serious incidents, reporting completeness, assurance cost and the quality of local deployment evidence. More reports should not automatically count as worse performance because stronger surveillance may reveal events that hidden tools miss.

The principle to test is simple:

> When a community can make clinical software more inspectable, more testable, more traceable and easier to improve safely, regulation should provide a proportionate way to share it. It should not make every hospital reinvent it in private.

Patient safety is not protected by keeping code hidden inside an organisational boundary. It is protected by accountable people doing rigorous work, producing reviewable evidence, monitoring real use and learning collectively when things go wrong.
