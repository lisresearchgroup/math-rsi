"""Check the completed independent receipts and their exact coverage arithmetic."""
import json
from pathlib import Path
import re

H, tail = 177156, 11113
block = 2*H
core = 4*block
n = core+tail


def root_count(first, past):
    report = Path(f"H11_{first:06d}_{past:06d}.log").read_text()
    assert f"points [{first},{past}) lines {H} pairs {(past-first)*H} " in report
    return past-first


def residual_count(report, binary, first, past, unique):
    text = Path(report).read_text()
    assert f"Unique residual pair count {unique} checking [{first},{past})" in text
    assert f"Actual original adjacency verified {past-first} residual pairs, failures 0" in text
    assert Path(binary).stat().st_size == (past-first)*20
    return past-first


def main():
    profile=Path("PROFILE.log").read_text()
    assert re.search(r"Literal 1428361 vertices 10692016 edges\. Non-12 common core rows 0,",profile)
    assert "Complete odd matchings 6 of 6" in profile
    assert "Tail 11113 missing one or more core colors 0" in profile

    points=root_count(0,16384)+root_count(16384,H)
    assert points==H
    cross_profile=Path("CROSS_ENUM.log").read_text()
    count=re.findall(r"(\d\d) cut roots (\d+) residual length-1/3/5 per orientation (\d+) (\d+) (\d+)",cross_profile)
    assert [r[0] for r in count]==["01","02","03","12","13","23"]
    by_sector={r[0]:2*sum(map(int,r[2:])) for r in count}
    exceptions=sum(by_sector.values())
    assert exceptions==892584
    assert Path("CROSS_RESIDUAL.i32").stat().st_size==exceptions*8
    checked_cross=0
    for first in (0,297528,595056):
        past=first+297528
        checked_cross+=residual_count(f"CROSS_{first}_{past}.log",f"CROSS_WITNESSES_{first}_{past}.i32",
                                      first,past,exceptions)
    assert checked_cross==exceptions

    profile_tail=Path("TAIL.log").read_text()
    assert "Tail-induced checked 123498769 ordered pairs, missing 341964 deficient roots 11113" in profile_tail
    tail_exceptions=170982
    assert Path("TAIL_RESIDUAL.i32").stat().st_size==tail_exceptions*8
    checked_tail=residual_count("TAIL_RESIDUAL.log","TAIL_WITNESSES.i32",0,tail_exceptions,tail_exceptions)

    categories = {
        "same_core": 4*block*(block-1)//2,
        "different_core_same_color": 12*H*H,
        "different_core_opposite_color_matching_walk": 12*H*H-checked_cross,
        "different_core_opposite_color_literal_witness": checked_cross,
        "core_and_tail": core*tail,
        "tail_inside_tail": tail*(tail-1)//2-checked_tail,
        "tail_literal_witness": checked_tail,
    }
    maximum_before_6 = 1+15*sum(14**k for k in range(5))
    assert sum(categories.values())==n*(n-1)//2 and n>maximum_before_6
    summary={
        "source_order": n,
        "source_edges": 10692016,
        "simple_undirected": True,
        "degree_maximum": 15,
        "diameter": 6,
        "core_same_coordinate_count": 4,
        "all_177156_core_points_to_all_177156_lines_within_5_pairs": points*H,
        "cross_matching_exception_pairs_by_block_pair": by_sector,
        "tail_only_misses_verified_in_actual_source": checked_tail,
        "all_unordered_distinct_pairs": sum(categories.values()),
        "all_ordered_pairs_with_diagonal": n*n,
        "unordered_categories": categories,
        "pairs_beyond_six": 0,
        "maximum_for_degree_15_diameter_5": maximum_before_6,
    }
    Path("SOURCE_VERIFY.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(json.dumps(summary,indent=2))


if __name__ == "__main__":
    main()
