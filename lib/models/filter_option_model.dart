class FilterOption {
  final String id; // ប្រើ ID ងាយស្រួលផ្ទៀងផ្ទាត់ជាង Title
  final String label;

  FilterOption({required this.id, required this.label});
}

class FilterSection {
  final String title;
  final List<FilterOption> options;

  FilterSection({required this.title, required this.options});
}

final List<FilterSection> filterSections = [
  FilterSection(
    title: "Work Type",
    options: [
      FilterOption(id: "wt_onsite", label: "Onsite (Work from Office)"),
      FilterOption(id: "wt_remote", label: "Remote (Work from Home)"),
    ],
  ),

  FilterSection(
    title: "Job Level",
    options: [
      FilterOption(id: "jl_intern", label: "Internship / OJT"),
      FilterOption(id: "jl_entry", label: "Entry Level / Junior, Apprentice"),
      FilterOption(id: "jl_associate", label: "Associate / Supervisor"),
      FilterOption(id: "jl_mid", label: "Mid-Senior Level / Manager"),
      FilterOption(id: "jl_director", label: "Director / Executive"),
    ],
  ),
  FilterSection(
    title: "Employment Type",
    options: [
      FilterOption(id: "et_full", label: "Full Time"),
      FilterOption(id: "et_part", label: "Part Time"),
      FilterOption(id: "et_free", label: "Freelance"),
      FilterOption(id: "et_contract", label: "Contractual"),
    ],
  ),
  FilterSection(
    title: "Experience",
    options: [
      FilterOption(id: "ex_none", label: "No Experience"),
      FilterOption(id: "ex_1_5", label: "1 - 5 Years"),
      FilterOption(id: "ex_6_10", label: "6 - 10 Years"),
      FilterOption(id: "ex_10plus", label: "More Than 10 Years"),
    ],
  ),
  FilterSection(
    title: "Education",
    options: [
      FilterOption(id: "ed_less_high", label: "Less Than High School"),
      FilterOption(id: "ed_high", label: "High School"),
      FilterOption(id: "ed_associate", label: "Associate's Degree"),
      FilterOption(id: "ed_bachelor", label: "Bachelor's Degree"),
      FilterOption(id: "ed_master", label: "Master's Degree"),
      FilterOption(id: "ed_doctor", label: "Doctoral or Professional Degree"),
    ],
  ),
  FilterSection(
    title: "Job Function",
    options: [
      FilterOption(id: "jf_acc", label: "Accounting and Finance"),
      FilterOption(id: "jf_admin", label: "Administration and Coordination"),
      FilterOption(id: "jf_arch", label: "Architecture and Engineering"),
      FilterOption(id: "jf_it", label: "IT and Software"),
      FilterOption(id: "jf_media", label: "Media and Creatives"),
      FilterOption(id: "jf_write", label: "Writing and Content"),
    ],
  ),
];
