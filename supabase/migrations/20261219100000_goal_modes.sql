-- Goal modes: lose (the original cut), maintain, or gain.
-- Adds the gain pace and a target weight for gaining, and a minimum body fat goal for women.
-- Existing profiles become 'lose' and nothing about their plan changes.
--
-- daily_targets.deficit_kcal is unchanged: positive = eating below burn, negative = eating above it (a surplus).

alter table public.profile
  add column goal text not null default 'lose' check (goal in ('lose', 'maintain', 'gain')),
  add column gain_rate_pct numeric(3,2) not null default 0.25 check (gain_rate_pct between 0.10 and 0.50), -- % of bodyweight gained per week
  add column target_weight_kg numeric(5,1) check (target_weight_kg between 30 and 250); -- used by the gain goal

-- Essential fat for women is about 10-13%; a goal below 18% risks health problems, so it isn't allowed.
-- Checked separately from the old 3-40 range so a man's 10% goal still passes.
alter table public.profile
  add constraint profile_female_bf_floor check (sex <> 'female' or target_bf_pct >= 18);
