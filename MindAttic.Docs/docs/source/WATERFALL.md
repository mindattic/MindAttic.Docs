# The waterfall: every open story and task, source to sea

> Copied into the public hub by MindAttic.Docs (MAD-T16); private repos' rows and trees are left out.

> Generated 2026-11-30 14:51 by `MindAttic.Agency/shared/waterfall/build-waterfall.ps1` from the ticket database (MAT-T462).
> Do not edit: change the tickets and rerun. The source is `docs/ECOSYSTEM.md`; the method is
> `mindattic-agent-standard/docs/source-to-sea.md`. Wave 0 can start now; each later wave starts when the waves
> before it finish. Inside a wave everything runs in parallel; higher priority first.

**1411 open leaves** (stories and tasks) in **94 repos**, **29 waves**; open tickets in all: 2549.

**Waiting for the owner's approval:** M.CAPT-T244, M.CAPT-T247, GAD-T969, GAD-T970, GAD-T971, GAD-T972, GAD-T973, GAD-T974, GAD-T993, GAD-T994, GAD-T995, GAD-T996, GAD-T997, GAD-T998, GAD-T999, GAD-T1000, GAD-T1001, GAD-T1002, GAD-T1003, GAD-T1004, GAD-T1005, GAD-T1006, GAD-T1007, GAD-T1008, M.VALT-T219, M.VALT-T220, M.VALT-T221, M.VALT-T222, M.VALT-T223, M.VALT-T224, M.VALT-T225, M.VALT-T226, M.VALT-T227, M.VALT-T228, M.VALT-T229, M.VALT-T230, M.VALT-T231, M.VALT-T232, M.VALT-T233, M.VALT-T234, M.VALT-T235, M.VALT-T236, M.VALT-T237, M.VALT-T238, M.VALT-T239, GG-T2272, AF-T29, MAD-T21, MAD-T22, DW-T17, DW-T18

| Wave | Leaves | Repos |
|---|---|---|
| 0 | 566 | 93 |
| 1 | 174 | 73 |
| 2 | 138 | 63 |
| 3 | 83 | 45 |
| 4 | 60 | 31 |
| 5 | 91 | 31 |
| 6 | 28 | 23 |
| 7 | 36 | 26 |
| 8 | 30 | 23 |
| 9 | 30 | 19 |
| 10 | 17 | 15 |
| 11 | 17 | 14 |
| 12 | 8 | 7 |
| 13 | 8 | 7 |
| 14 | 8 | 6 |
| 15 | 14 | 6 |
| 16 | 18 | 7 |
| 17 | 27 | 6 |
| 18 | 15 | 5 |
| 19 | 16 | 6 |
| 20 | 11 | 6 |
| 21 | 4 | 3 |
| 22 | 2 | 2 |
| 23 | 3 | 2 |
| 24 | 2 | 2 |
| 25 | 2 | 1 |
| 26 | 1 | 1 |
| 27 | 1 | 1 |
| 28 | 1 | 1 |

## Part 1: the waves (build order)

### Wave 0

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| MindAttic.Media.Capture | M.CAPT-T244 | task | Fails on main: MindAttic.Media.Capture.Windows.Tests.FrameRingTests.Fr | 1148 |  |
| MindAttic.Media.Capture | M.CAPT-T247 | task | Fails on main: MindAttic.Media.Capture.Windows.Tests.TraySettingsTests | 1147 |  |
| MindAttic.Orchestrator | M.ORCH-T2368 | task | Fails on main: MindAttic.Orchestrator.Tests.TimelapseCaptureTests.A_mi | 1146 |  |
| MindAttic.Orchestrator | M.ORCH-T2369 | task | Fails on main: MindAttic.Orchestrator.Tests.BranchBuildsTests.Each_wor | 1145 |  |
| MindAttic.Orchestrator | M.ORCH-T2371 | task | Fails on main: MindAttic.Orchestrator.Tests.LinkProbeTests.A_source_th | 1144 |  |
| MindAttic.Orchestrator | M.ORCH-T2372 | task | Fails on main: MindAttic.Orchestrator.Tests.AgentGateTests.A_commented | 1143 |  |
| MindAttic.Orchestrator | M.ORCH-T2373 | task | Fails on main: MindAttic.Orchestrator.Tests.PlanningTests.A_reserved_t | 1142 |  |
| MindAttic.Orchestrator | M.ORCH-T2374 | task | Fails on main: MindAttic.Orchestrator.Tests.LampSettingsTests.EverySet | 1141 |  |
| MindAttic.Orchestrator | M.ORCH-T2379 | task | Fails on main: MindAttic.Orchestrator.Tests.SchedulerTests.A_task_unde | 1140 |  |
| MindAttic.Orchestrator | M.ORCH-T2389 | task | Fails on main: MindAttic.Orchestrator.Tests.SidebarTicketsTests.The_si | 1139 |  |
| MindAttic.Orchestrator | M.ORCH-T2390 | task | Fails on main: MindAttic.Orchestrator.Tests.LampSettingsTests.The_mani | 1138 |  |
| MindAttic.Orchestrator | M.ORCH-T2391 | task | Fails on main: MindAttic.Orchestrator.Tests.SettingsModalTests.A_singl | 1137 |  |
| MindAttic.Scheduler | M.SCHD-T90 | task | Fails on main: MindAttic.Scheduler.Core.Tests.DatabaseSyncRunnerTests. | 1136 |  |
| MindAttic.Scheduler | M.SCHD-T91 | task | Fails on main: MindAttic.Scheduler.Core.Tests.TemporalPairSyncTests.Ve | 1135 |  |
| Tutor | TUT-T188 | task | Fails on main: Tutor.Tests.Lamp.TutorSettingTests.EverySettingHasItsOw | 1134 |  |
| Gadfly | GAD-T969 | ? | Fails on main: Gadfly.Tests.Engine.QuestionStreamingTests.AReplyRunnin | 1133 |  |
| Gadfly | GAD-T970 | ? | Fails on main: Gadfly.Tests.Engine.OneQuestionPerTurnTests.AFirstQuest | 1132 |  |
| Gadfly | GAD-T971 | ? | Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.LeavesRoomForU | 1131 |  |
| Gadfly | GAD-T972 | ? | Fails on main: Gadfly.Tests.Engine.OneQuestionPerTurnTests.AnOverlongD | 1130 |  |
| Gadfly | GAD-T973 | ? | Fails on main: Gadfly.Tests.Engine.ExamPromptsTests.Question_ForbidsRe | 1129 |  |
| Gadfly | GAD-T974 | ? | Fails on main: Gadfly.Tests.Server.Scenarios.MasterPlanScenarioTests.S | 1128 |  |
| Gadfly | GAD-T993 | ? | Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.Retention_Re | 1127 |  |
| Gadfly | GAD-T994 | ? | Fails on main: Gadfly.Tests.Server.StaleSessionSweepTests.AbandonedSes | 1126 |  |
| Gadfly | GAD-T995 | ? | Fails on main: Gadfly.Tests.Engine.PlannerSimulationTests.ScenarioH_Li | 1125 |  |
| Gadfly | GAD-T996 | ? | Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TurnLimit_Ends | 1124 |  |
| Gadfly | GAD-T997 | ? | Fails on main: Gadfly.Tests.Server.Scenarios.MasterPlanScenarioTests.S | 1123 |  |
| Gadfly | GAD-T998 | ? | Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TimeMultiplier | 1122 |  |
| Gadfly | GAD-T999 | ? | Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.Skipping_OrA | 1121 |  |
| Gadfly | GAD-T1000 | ? | Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TimeIsCheckedB | 1120 |  |
| Gadfly | GAD-T1001 | ? | Fails on main: Gadfly.Tests.Server.SessionOrchestratorTests.AnsweringP | 1119 |  |
| Gadfly | GAD-T1002 | ? | Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.NoSynthesis_Wh | 1118 |  |
| Gadfly | GAD-T1003 | ? | Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.SkipReflecti | 1117 |  |
| Gadfly | GAD-T1004 | ? | Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TimeUp_EndsThe | 1116 |  |
| Gadfly | GAD-T1005 | ? | Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.Answering_St | 1115 |  |
| Gadfly | GAD-T1006 | ? | Fails on main: Gadfly.Tests.Server.LiveSessionTests.TimeUpFromAnOldCou | 1114 |  |
| Gadfly | GAD-T1007 | ? | Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.AfterTheLast | 1113 |  |
| Gadfly | GAD-T1008 | ? | Fails on main: Gadfly.Tests.Server.Scenarios.MasterPlanScenarioTests.S | 1112 |  |
| MindAttic.Vault | M.VALT-T219 | ? | Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ | 1111 |  |
| MindAttic.Vault | M.VALT-T220 | ? | Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ | 1110 |  |
| MindAttic.Vault | M.VALT-T221 | ? | Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ | 1109 |  |
| MindAttic.Vault | M.VALT-T222 | ? | Fails on main: MindAttic.Vault.Desktop.Tests.EqualTabWidthsTests.Enabl | 1108 |  |
| MindAttic.Vault | M.VALT-T223 | ? | Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ | 1107 |  |
| MindAttic.Vault | M.VALT-T224 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.SettingsFileTests.No_se | 1106 |  |
| MindAttic.Vault | M.VALT-T225 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.CredentialTests.Each_re | 1105 |  |
| MindAttic.Vault | M.VALT-T226 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.CredentialTests.Each_re | 1104 |  |
| MindAttic.Vault | M.VALT-T227 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Saving_e | 1103 |  |
| MindAttic.Vault | M.VALT-T228 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Saving_e | 1102 |  |
| MindAttic.Vault | M.VALT-T229 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Saving_e | 1101 |  |
| MindAttic.Vault | M.VALT-T230 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection | 1100 |  |
| MindAttic.Vault | M.VALT-T231 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Editing_ | 1099 |  |
| MindAttic.Vault | M.VALT-T232 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Editing_ | 1098 |  |
| MindAttic.Vault | M.VALT-T233 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection | 1097 |  |
| MindAttic.Vault | M.VALT-T234 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection | 1096 |  |
| MindAttic.Vault | M.VALT-T235 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.CredentialTests.Each_re | 1095 |  |
| MindAttic.Vault | M.VALT-T236 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Editing_ | 1094 |  |
| MindAttic.Vault | M.VALT-T237 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection | 1093 |  |
| MindAttic.Vault | M.VALT-T238 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection | 1092 |  |
| MindAttic.Vault | M.VALT-T239 | ? | Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection | 1091 |  |
| GridGame.Unity | GG-T1711 | task | Battle kinds in launcher | 1090 |  |
| GridGame.Unity | GG-T1713 | task | Moors battles batch 1 | 1090 |  |
| GridGame.Unity | GG-T1722 | task | Screen space route and markers | 1090 |  |
| GridGame.Unity | GG-T1724 | task | Map tiles and edge fog | 1090 |  |
| GridGame.Unity | GG-T1729 | task | Map clouds weather grade | 1090 |  |
| GridGame.Unity | GG-T1731 | task | Location card | 1090 |  |
| GridGame.Unity | GG-T1739 | task | Nav Campaign opens map | 1090 |  |
| GridGame.Unity | GG-T1743 | task | Author moors region | 1090 |  |
| MindAttic.Relay | M.RLY-T91 | task | Solution scaffold | 1090 |  |
| MindAttic.Vault | M.VALT-T205 | task | Catalog the top 10 and tier 2 | 1090 |  |
| Tutor | TUT-T137 | task | Remove Azure leftovers after the 2026-11-26 decommission (MAT-T297): a | 1090 |  |
| GridGame.Unity | GG-T2058 | task | Healing on the road | 1080 |  |
| GridGame.Unity | GG-T2059 | task | Crafting on slice pacing | 1080 |  |
| GridGame.Unity | GG-T2060 | task | Repairing in the slice | 1080 |  |
| GridGame.Unity | GG-T2063 | task | Slice ending and credits | 1080 |  |
| Tutor | TUT-T138 | task | Tutor on R: | 1080 |  |
| Tutor | TUT-T185 | task | BIBLE local-only update | 1070 |  |
| Tutor | TUT-T21 | task | docs/overview.md (the former README; README.md is a wiki pointer since | 1070 |  |
| MindAttic.Vault | M.VALT-T213 | task | Resolver reads Vault only | 1060 |  |
| MindAttic.Vault | M.VALT-T217 | task | Device keys provisioned from Vault | 1060 |  |
| SpaceGod.Unreal | US-T946 | task | Film the tour lossless | 1010 |  |
| AssetForge | AF-T19 | task | assetforge on R: | 990 |  |
| Auto.WebNav | AWN2-T10 | task | README to 5.0.0 | 990 |  |
| Automata | AUT-T60 | task | Fix verify-demos failures | 990 |  |
| Corobs | COR-T61 | task | Regenerate and diff vectors | 990 |  |
| Dissertation.ElenchusAtScale | DEAS-T14 | task | Draft Chapter 7 design | 990 |  |
| Dissertation.SyntheticExchangeTheory | SET-T107 | task | Owner reviews text decisions | 990 |  |
| Dissertation.SyntheticExchangeTheory | SET-T75 | task | Choose program and rules | 990 |  |
| Dissertation.Tools | DT-T2 | task | Pages download line | 990 |  |
| Formicarium | FOR-T44 | task | Default DB to local SQL | 990 |  |
| Hardware.ChiMesh | HCM-T6 | task | provision-node -Psk parameter | 990 |  |
| Hardware.Claudia | HC-T6 | task | Refresh prices and stock | 990 |  |
| IdeaCms | IDEA-T89 | task | IdeaCms on R: | 990 |  |
| IdiotProof | IP-T634 | task | Formation trigger config | 990 |  |
| JellyFinPoster | JFP-T14 | task | Library lookup (get_library_item_id) takes the first VirtualFolder who | 990 |  |
| JobHunt | JH-T4 | task | NUnit tests for LinkedInSearcher browser flow (JobHunt.Core/Boards/Lin | 990 |  |
| JoyceFit | JF-T31 | task | Fill in real details | 990 |  |
| MediaButler | MB-T4 | task | NUnit tests for AuditLog (MediaButler/Pipeline/AuditLog.cs) with LOCAL | 990 |  |
| MediaButler | MB-T5 | task | NUnit tests for FileBotStage (MediaButler/Pipeline/FileBotStage.cs), u | 990 |  |
| MindAttic.Agency | MAT-T217 | task | Port mirror-only edits to Agency | 990 |  |
| MindAttic.Agency | MAT-T340 | task | Port charter templates into Agency | 990 |  |
| MindAttic.Authentication | M.AUTH-T11 | task | NUnit tests for AuthBootstrapper.SeedAdminAsync and UserStore (Service | 990 |  |
| MindAttic.Authentication | M.AUTH-T4 | task | NUnit tests for MfaEnrollmentService (Services/MfaEnrollmentService.cs | 990 |  |
| MindAttic.Authentication | M.AUTH-T5 | task | NUnit tests for PasswordChangeService (Services/PasswordChangeService. | 990 |  |
| MindAttic.Browser | M.BRWS-T10 | task | Log to MindAttic.Log: the app writes startup, user actions that change | 990 |  |
| MindAttic.Components | M.COMP-T255 | task | Legacy button baselines | 990 |  |
| MindAttic.Deploy | M.DPLY-T18 | task | projects.json app 'cursory' is enabled but mindattic/Cursory is archiv | 990 |  |
| MindAttic.Deploy | M.DPLY-T19 | task | projects.json app 'personagallery' is enabled but its sourceDir ../Min | 990 |  |
| MindAttic.Deploy | M.DPLY-T48 | task | Disable Azure app targets | 990 |  |
| MindAttic.Docs | MAD-T14 | task | Hub docs | 990 |  |
| MindAttic.Export | M.EXPT-T34 | task | Figure captions split from their image at page breaks: keep the bold ' | 990 |  |
| MindAttic.Helpers | M.HELP-T31 | task | Pack Helpers 1.0.0 | 990 |  |
| MindAttic.Launcher | M.LNCH-T150 | task | Launcher Debug and Release verified | 990 |  |
| MindAttic.Legion | M.LEGN-T26 | task | Mistral answers or leaves the panel | 990 |  |
| MindAttic.Log | M.LOGS-T5 | task | NUnit tests for MindAtticSqliteSink batching and M.LOGS-LAW-3 resilien | 990 |  |
| MindAttic.Media.Capture | M.CAPT-T47 | task | Session end time is read before the tape stops, dropping the last ~0.5 | 990 |  |
| MindAttic.Media.Capture | M.CAPT-T48 | task | A finalizer running mid-session can overwrite the session manifest | 990 |  |
| MindAttic.Media.Capture | M.CAPT-T50 | task | With the kill switch off (engine disabled) and session recording on, a | 990 |  |
| MindAttic.Psst | M.PSST-T30 | task | Email-to-SMS Gmail SMTP auth rejected: 'Username and Password not acce | 990 |  |
| MindAttic.Relay | M.RLY-T49 | task | Proto definitions | 990 |  |
| MindAttic.Relay | M.RLY-T50 | task | Subjects class | 990 |  |
| MindAttic.Relay | M.RLY-T51 | task | Envelope and headers | 990 |  |
| MindAttic.Storage | M.MDIA-T4 | task | NUnit tests for AddMedia DI wiring on the supported local-disk path: A | 990 |  |
| MindAttic.Telemetry | M.TELE-T32 | task | Refresh Unity plugin DLL | 990 |  |
| MindAttic.Vault | M.VALT-T126 | task | Remove Vault.Desktop Azure profile | 990 |  |
| MindAttic.Web | M.WEB-T4 | task | ryandebraal.com: replace the toolbar buttons' native title tooltips wi | 990 |  |
| MindAttic.Webcam | ET-T30 | task | Declare the licence and carry MediaPipe's Apache-2.0 notice | 990 |  |
| MindPuck.Unity | MPU-T12 | feature | Installed from the run menu | 990 |  |
| MindPuck.Unreal | MIN-T10 | feature | Installed from the run menu | 990 |  |
| MindPuck.Web | MP-T14 | task | Fake-camera smoke of /play/ | 990 |  |
| Mods.Cyberpunk2077.ShootDodge | C2SD-T82 | task | Finalize page text | 990 |  |
| Mods.Cyberpunk2077.ShootDodge | C2SD-T83 | task | Page screenshots | 990 |  |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T27 | task | Head-on wall latch bug | 990 |  |
| Mods.GTFO.CrashTestDummies | G.CTD-T56 | task | README install from listing | 990 |  |
| Mods.GTFO.EZ.AbsurdItems | GAI-T33 | task | Compatibility rule documented | 990 |  |
| Mods.GTFO.EZ.AbsurdItems | GAI-T48 | task | README matches v22 | 990 |  |
| Mods.GTFO.EZ.AbsurdMoves | GAM-T75 | task | README matches v22 | 990 |  |
| Mods.GTFO.EZ.AbsurdWeapons | G.AWPN-T216 | task | Bots fire beam weapons | 990 |  |
| Mods.GTFO.EZ.Shared | GES-T20 | task | Pin consumers to Shared HEAD | 990 |  |
| Mods.GTFO.EZ.Shared | GES-T21 | task | Cut CHANGELOG 22.0.0 | 990 |  |
| Mods.GTFO.SkipDrop | G.SD-T30 | task | README install from listing | 990 |  |
| Mods.MechWarrior5.SaveEditor | M5SE-T172 | task | Quarantine letter for 7.0.0 | 990 |  |
| Mods.RogueTrader.Brevity | RTB-T255 | task | Retake 3.0.0 screenshots | 990 |  |
| Mods.RogueTrader.Overwatch | RTO-T106 | task | Sniper rifle activation bug | 990 |  |
| OpenCredentials | OC-T52 | task | Settings.DefaultConnectionString (v2/Shared/Settings.cs) still targets | 990 |  |
| ProcessLogger | PL-T28 | task | The logger's MindAttic.Log database grows ~1.7 GB a day: C:\Users\ryan | 990 |  |
| Prose | PRS-T1136 | task | Prose: remove Azure leftovers: delete .github/workflows/azure-deploy.y | 990 |  |
| Prose | PRS-T1408 | task | Audio on local disk via Storage | 990 |  |
| TaxRateCollector | TRC-T58 | task | Dev connection string | 990 |  |
| ThinkTank | TT-T80 | task | Remove Azure leftovers after the 2026-11-26 decommission (MAT-T297): . | 990 |  |
| TownWalker | GGC-T48 | task | Six-demo labcheck pass | 990 |  |
| Tutor | TUT-T146 | task | Users.razor's mutating handlers (SaveUser, DeactivateUser, etc.) call  | 990 |  |
| Tutor | TUT-T147 | task | Library.razor's ToggleAsync/RemoveAsync (lines 228-242) discard the bo | 990 |  |
| Tutor | TUT-T148 | task | Library.razor's AsAdminAsync (lines 146-158) only catches Unauthorized | 990 |  |
| Unity.Multiplayer | UM-T94 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.Chain | U.CHN-T115 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.Hare | U.HARE-T123 | task | Controls screen: while a binding listens, RoomFlowDirector's always-en | 990 |  |
| Unity.Rea.Hare | U.HARE-T133 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.Incognito | U.INC-T59 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.Overworld | U.OVW-T105 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.ProjectVania | U.VAN-T44 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.QuickDuel | UQD-T100 | task | Exhaustive bughunt | 990 |  |
| Unity.Rea.Ricochet | U.RICO-T167 | task | Splash room parity: the original splashscreen room is on bg_black (roo | 990 |  |
| Unity.Rea.Ricochet | U.RICO-T168 | task | Startup credits room parity: the original startup_credits room is on b | 990 |  |
| Unity.Rea.Ricochet | U.RICO-T173 | task | Exhaustive bughunt | 990 |  |
| Unity.Shared | MAU-T24 | task | Exhaustive bughunt | 990 |  |
| Unreal.Playground | UNR-T142 | task | Title screen | 990 |  |
| Unreal.Shared | UNRE-T5 | task | Exhaustive bughunt | 990 |  |
| Unstuck | UNS-T38 | task | Unstuck on R: | 990 |  |
| AssetForge | AF-T26 | story | Clean up and crop images | 985 |  |
| AssetForge | AF-T21 | task | Licence-clean dependencies | 980 |  |
| Automata | AUT-T20 | task | Stop registering the MindAttic.Automata.Tick scheduled task (SchTasksR | 980 |  |
| Dissertation.SyntheticExchangeTheory | SET-T76 | task | Choose and add license | 980 |  |
| Dissertation.SyntheticExchangeTheory | SET-T77 | task | Earlier ethics paper | 980 |  |
| Formicarium | FOR-T7 | task | NUnit tests for dashboard Models/DeviceState.cs helpers and firmware c | 980 |  |
| GridGame.Unity | GG-T1973 | task | Stage select: region cards with an art strip, recommended level and ne | 980 |  |
| GridGame.Unity | GG-T2086 | task | Heroes on the system | 980 |  |
| GridGame.Unity | GG-T2150 | task | uiaudit overlay states: capture dialogue box, coach card, Inspect card | 980 |  |
| GridGame.Unity | GG-T2168 | task | Front door uiaudit capture on iphone15pro (then galaxys25): python too | 980 |  |
| Hardware.ChiMesh | HCM-T10 | task | Refresh parts prices and links | 980 |  |
| Hardware.ChiMesh | HCM-T9 | task | Drop stale README.htm references | 980 |  |
| IdeaCms | IDEA-T104 | task | Local SQL defaults | 980 |  |
| JellyFinPoster | JFP-T8 | task | Retire scripts/register_scheduled_task.ps1 and its README steps (job n | 980 |  |
| JobHunt | JH-T7 | task | NUnit tests for JobPosting.AnnualizedSalary (JobHunt.Core/Jobs/JobPost | 980 |  |
| MediaButler | MB-T39 | task | BaseSettings overlay tests | 980 |  |
| MediaButler | MB-T6 | task | NUnit tests for Pipeline.PipelineRunner orchestration (MediaButler/Pip | 980 |  |
| MindAttic.Agency | MAT-T107 | task | Memory guard agent rule | 980 |  |
| MindAttic.Agency | MAT-T134 | task | Agent standard 'Clean up after yourself': name the Orchestrator's Temp | 980 |  |
| MindAttic.Agency | MAT-T137 | task | Agent standard: the hand-start instructions should run 'orchestrator c | 980 |  |
| MindAttic.Agency | MAT-T342 | task | README covers every script | 980 |  |
| MindAttic.Authentication | M.AUTH-T6 | task | NUnit tests for CookieValidation.ValidateAsync (Web/CookieValidation.c | 980 |  |
| MindAttic.Authentication | M.AUTH-T7 | task | NUnit tests for MaRevalidatingAuthenticationStateProvider.ValidateAuth | 980 |  |
| MindAttic.Deploy | M.DPLY-T78 | story | Ships MediaWiki sites | 980 |  |
| MindAttic.Docs | MAD-T16 | task | Ecosystem pages in the hub | 980 |  |
| MindAttic.Export | M.EXPT-T25 | task | A docx book whose final chapter ends on a tenet page and that has a gl | 980 |  |
| MindAttic.Helpers | M.HELP-T33 | task | Pack ascii-align tool | 980 |  |
| MindAttic.Legion | M.LEGN-T52 | task | Tally tests | 980 |  |
| MindAttic.Legion | M.LEGN-T53 | task | Refill tests | 980 |  |
| MindAttic.Legion | M.LEGN-T54 | task | Judge path tests | 980 |  |
| MindAttic.Log | M.LOGS-T6 | task | NUnit tests for LoggerConfigurationExtensions.WriteToMindAtticLog and  | 980 |  |
| MindAttic.Media.Capture | M.CAPT-T49 | task | ffmpeg runs without redirected stdin, so console keystrokes can abort  | 980 |  |
| MindAttic.Media.Capture | M.CAPT-T59 | task | A non-session tape replaced after its encoder died is never deleted (E | 980 |  |
| MindAttic.Media.Capture | M.CAPT-T67 | task | An event raised on a tape that was later replaced still gets the wrong | 980 |  |
| MindAttic.Orchestrator | M.ORCH-T2132 | task | Stale private index reverts | 980 |  |
| MindAttic.Psst | M.PSST-T17 | task | Log to MindAttic.Log (3.0.0): every app/CLI entry point writes to the  | 980 |  |
| MindAttic.Scheduler | M.SCHD-T77 | task | Scheduler C: cleanup | 980 |  |
| MindAttic.Web | M.WEB-T13 | task | ryandebraal.com: use the Tag component's tip script. After the next Mi | 980 |  |
| MindAttic.Webcam | ET-T29 | task | Neutral look-away summary | 980 |  |
| MindPuck.Unity | MPU-T14 | task | Unity freeze notice | 980 |  |
| MindPuck.Unreal | MIN-T12 | task | Unreal freeze notice | 980 |  |
| Mods.RogueTrader.Overwatch | RTO-T107 | task | Cone outline look | 980 |  |
| Mods.RogueTrader.Shared | RTS-T20 | task | README repo names | 980 |  |
| ProcessLogger | PL-T9 | task | ProcessLogger.Frontend writes %TEMP%\processlogger-debug.log instead o | 980 |  |
| Prose | PRS-T1133 | task | Prose: add .agent/publish.json and .agent/run.json so the shared run m | 980 |  |
| SpaceGod.Unreal | US-T897 | task | Measure carrier fight frame time | 980 |  |
| TaxRateCollector | TRC-T106 | feature | Run-menu deploy on R: | 980 |  |
| ThinkTank | TT-T85 | feature | Installed like every app | 980 |  |
| TownWalker | GGC-T4 | task | NUnit tests for LabSession edge cases (Assets/Lab/Core/Town.cs): Scan  | 980 |  |
| Tutor | TUT-T145 | task | FinalExamTab.StartExam (Tutor.Shared/Components/FinalExamTab.razor:223 | 980 |  |
| UnityRonin | U.RON-T42 | task | Duel health and combo HUD | 980 |  |
| UnityRonin | U.RON-T43 | task | Game-over and retry screen | 980 |  |
| MindAttic.Deploy | M.DPLY-T13 | task | Log to MindAttic.Log (3.0.0): every app/CLI entry point writes to the  | 975 |  |
| Automata | AUT-T61 | task | Delete a dataset | 970 |  |
| GridGame.Unity | GG-T2103 | task | Cut per-frame costs | 970 |  |
| IdeaCms | IDEA-T213 | task | Drop MindAttic.Storage.Azure | 970 |  |
| IdeaCms | IDEA-T88 | task | Remove Azure leftovers after the 2026-11-26 decommission (MAT-T297): i | 970 |  |
| JoyceFit | JF-T15 | task | deck.htm: on very small phones (320x568) the fixed 100vh slides with o | 970 |  |
| MediaButler | MB-T46 | task | VariationCatalog tests | 970 |  |
| MindAttic.Agency | MAT-T253 | task | Retire Azure wake tooling | 970 |  |
| MindAttic.Authentication | M.AUTH-T10 | task | NUnit tests for DevAuthBypass (Web/DevAuthBypass.cs, Debug/MA_DEV_AUTH | 970 |  |
| MindAttic.Authentication | M.AUTH-T8 | task | NUnit tests for the /_ma-auth endpoints in Web/AuthEndpoints.cs via a  | 970 |  |
| MindAttic.Authentication | M.AUTH-T9 | task | NUnit tests for UseMindAtticAuthentication middleware (Web/MindAtticAu | 970 |  |
| MindAttic.Docs | MAD-T18 | task | Coverage report | 970 |  |
| MindAttic.Legion | M.LEGN-T5 | task | NUnit tests for LlmVotingService.DecideAsync and CreatePanel: DecideAs | 970 |  |
| MindAttic.Legion | M.LEGN-T7 | task | NUnit tests for LegionClient Claude thinking helpers: ClaudeModelDefau | 970 |  |
| MindAttic.Legion | M.LEGN-T9 | task | NUnit tests for CircuitBreaker (Services/CircuitBreaker.cs) as a unit: | 970 |  |
| MindAttic.Media.Capture | M.CAPT-T51 | task | 'capture save' ends a running 'serve' session | 970 |  |
| MindAttic.Media.Capture | M.CAPT-T52 | task | WgcWindowSource.StopAsync still races a running frame callback: 0f553e | 970 |  |
| MindAttic.Media.Capture | M.CAPT-T64 | task | Tray app: a screenshot taken in the same second another engine starts  | 970 |  |
| MindAttic.Orchestrator | M.ORCH-T2347 | task | AgentGate.cs claude_config(): a lock held past its ~1s retry budget st | 970 |  |
| OpenCredentials | OC-T64 | task | Committed screenshots name real third-party repos that are leaking sec | 970 |  |
| SpaceGod.Unreal | US-T1003 | task | Packaged builds: kit meshes (USC, Star Sparrow) allow CPU access so na | 970 |  |
| SpaceGod.Unreal | US-T993 | task | Redeploy and verify SpaceGod plays as a normal game: loading screen, s | 970 |  |
| ThinkTank | TT-T89 | task | Bump to Legion 28 | 970 |  |
| Tutor | TUT-T141 | task | UserProgressService (Tutor.Core/Services/UserProgressService.cs:17) is | 970 |  |
| Tutor | TUT-T142 | task | ConceptMapCollectionService (Tutor.Core/Services/ConceptMapCollectionS | 970 |  |
| Tutor | TUT-T143 | task | CourseConceptMapService.MergedMapsDirectory (Tutor.Core/Services/Cours | 970 |  |
| Tutor | TUT-T149 | task | VectorStoreService.SaveChunksAsync (Tutor.Ingestion/Storage/VectorStor | 970 |  |
| Tutor | TUT-T150 | task | BlazorSecurePreferences.Remove and CliSecurePreferences.Remove use a b | 970 |  |
| UnityRonin | U.RON-T44 | task | CC0 sound cues | 970 |  |
| Automata | AUT-T51 | task | Automata C: cleanup | 960 |  |
| MediaButler | MB-T42 | task | Wpf PipelineRunner tests | 960 |  |
| MindAttic.Agency | MAT-T11 | task | Delete the retired codex-standard/ README.htm engine folder (build-rea | 960 |  |
| MindAttic.Agency | MAT-T49 | task | docs/workspace-repos.json (workspace root) still lists two repos the L | 960 |  |
| MindAttic.Launcher | M.LNCH-T165 | task | Fix stale exe comments | 960 |  |
| Tutor | TUT-T139 | task | LlmServiceRouter.GetCurrentService (Tutor.Core/Services/LlmServiceRout | 960 |  |
| Tutor | TUT-T140 | task | Logs through MindAttic.Log | 960 |  |
| Tutor | TUT-T151 | task | CourseBuildPipeline (Tutor.Cli/Pipeline/CourseBuildPipeline.cs:149-162 | 960 |  |
| GridGame.Unity | GG-T1141 | task | Owner listening pass on device speakers and headphones: music 0.6 vs S | 950 |  |
| GridGame.Unity | GG-T1215 | task | Art needing owner/artist: mixed-up male portraits (Prize Fighter, Pugi | 950 |  |
| GridGame.Unity | GG-T462 | task | Generate missing Suno tracks | 950 |  |
| GridGame.Unity | GG-T463 | task | Pick and buy SFX library | 950 |  |
| GridGame.Unity | GG-T492 | task | Generate gap art | 950 |  |
| AssetForge | AF-T28 | story | Normalise meshes for any engine | 900 |  |
| MindAttic.Agency | MAT-T480 | story | Abstraction judged, not pattern-matched | 900 |  |
| MindAttic.Agency | MAT-T481 | story | Coordinator briefs audited against the source | 900 |  |
| MindAttic.Agency | MAT-T482 | story | Owner reviews agents' product calls | 900 |  |
| MindAttic.Legion | M.LEGN-T133 | story | Calls survive a dead key | 900 |  |
| Auto.WebNav | AWN2-T12 | task | Write UPGRADING.md | 890 |  |
| Automata | AUT-T17 | task | Bring docs/overview.md up to date for Automata 3.0 (what it is, setup, | 890 |  |
| Dissertation.ElenchusAtScale | DEAS-T18 | task | Bring research notes over | 890 |  |
| Dissertation.SyntheticExchangeTheory | SET-T78 | task | Close Appendix D items | 890 |  |
| Formicarium | FOR-T48 | task | Refresh BOM prices and links | 890 |  |
| Gadfly | GAD-T664 | task | Pilot demo org | 890 |  |
| GridGame.Studio | GGS-T44 | task | Regenerate schema for 1.0 content | 890 |  |
| GridGame.Unity | GG-T1333 | task | OWNER: logo and legal picks | 890 |  |
| Hardware.ChiMesh | HCM-T13 | task | Order parts for one node | 890 |  |
| IdeaCms | IDEA-T38 | task | /login looks half-styled: its heading renders in Times New Roman and o | 890 |  |
| IdeaCms | IDEA-T49 | task | Public /frontpage throws an IntersectionObserver rootMargin error on l | 890 |  |
| IdiotProof | IP-T667 | task | Local SQL code defaults | 890 |  |
| JellyFinPoster | JFP-T31 | task | JellyFinPoster deploy plan | 890 |  |
| JobHunt | JH-T33 | task | Log sink setup | 890 |  |
| MindAttic.Agency | MAT-T133 | task | allocate docs drop autostash | 890 |  |
| MindAttic.Agency | MAT-T135 | task | Concurrent commits swap messages | 890 |  |
| MindAttic.Agency | MAT-T158 | task | commit-gate.py override_paths() uses lstrip('./'), which strips a dotf | 890 |  |
| MindAttic.Authentication | M.AUTH-T124 | story | Invitation email sets a password | 890 |  |
| MindAttic.Authentication | M.AUTH-T38 | task | Let the host refuse an invitation acceptance with its own message | 890 |  |
| MindAttic.Components | M.COMP-T120 | task | Add MaCombo: a themed ComboBox style (chevron glyph with a Segoe Fluen | 890 |  |
| MindAttic.Components | M.COMP-T202 | task | Chip style | 890 |  |
| MindAttic.Launcher | M.LNCH-T163 | task | Remove Azure blob upload | 890 |  |
| MindAttic.Legion | M.LEGN-T72 | task | README pointer to docs wiki | 890 |  |
| MindAttic.Log | M.LOGS-T43 | task | Pack Log 4.0.0 | 890 |  |
| MindAttic.Media.Capture | M.CAPT-T254 | task | Tray app profiles | 890 |  |
| MindAttic.Orchestrator | M.ORCH-T2364 | task | Vault tunables: Sessions and Setup | 890 |  |
| MindAttic.Scheduler | M.SCHD-T45 | task | Register the IdiotProof.AllDayMovers job in jobs.json: every 5 minutes | 890 |  |
| MindAttic.Storage | M.MDIA-T10 | task | docs/overview.md: present the local-disk store (AddMedia) as the suppo | 890 |  |
| MindAttic.Tickets | M.TIX-T405 | task | Milestone tree view | 890 |  |
| MindAttic.Vault | M.VALT-T156 | task | README pointer to docs wiki | 890 |  |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T57 | task | Write NEXUS_PAGE.md | 890 |  |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T58 | task | Nexus page images | 890 |  |
| Mods.GTFO.EZ | G.EZ-T135 | task | GTFO.EZ README update | 890 |  |
| Mods.GTFO.EZ.AbsurdWeapons | G.AWPN-T247 | task | README matches live listing | 890 |  |
| Mods.MechWarrior5.SaveEditor | M5SE-T175 | task | Clans Pilots edits in game | 890 |  |
| Mods.MechWarrior5.SaveEditor | M5SE-T77 | task | Check edited mission saves in game | 890 |  |
| Mods.RogueTrader.Brevity | RTB-T276 | task | Brevity tools on R: | 890 |  |
| Mods.RogueTrader.Overwatch | RTO-T119 | task | Hunker Down ability | 890 |  |
| OpenCredentials | OC-T3 | task | NUnit tests for Scraper.ScanContent and Scraper.Fingerprint (v2/Cli/Sc | 890 |  |
| ProcessLogger | PL-T7 | task | NUnit tests for ProcessWatcherService gaps (with FakeCaptureSource): E | 890 |  |
| Prose | PRS-T1137 | story | REN | 890 |  |
| Prose | PRS-T1138 | story | PXL | 890 |  |
| Prose | PRS-T1139 | story | MxG | 890 |  |
| Prose | PRS-T1140 | story | CxC | 890 |  |
| Prose | PRS-T1141 | story | CYB3 | 890 |  |
| Prose | PRS-T1142 | story | CYB2 | 890 |  |
| Prose | PRS-T1143 | story | SRZR | 890 |  |
| Prose | PRS-T1144 | story | TWD | 890 |  |
| Prose | PRS-T1145 | story | TWU | 890 |  |
| Prose | PRS-T1146 | story | SPRW | 890 |  |
| Prose | PRS-T1147 | story | NxR | 890 |  |
| Prose | PRS-T1148 | story | TEST | 890 |  |
| Prose | PRS-T1149 | story | TLC | 890 |  |
| Prose | PRS-T1150 | story | ATTE | 890 |  |
| Prose | PRS-T1151 | story | CRIT | 890 |  |
| Prose | PRS-T1152 | story | RTR | 890 |  |
| Prose | PRS-T1153 | story | UNDR | 890 |  |
| Prose | PRS-T1154 | story | FNRS | 890 |  |
| Prose | PRS-T1167 | task | CYB1 (Pieces): F3 mostly passes but F1 is open (Copper, Fenris unverif | 890 |  |
| Prose | PRS-T1215 | task | IxS contributions IxS unit 1 | 890 |  |
| Prose | PRS-T1263 | task | BTL contributions campaign, beats 9-16 of Between the Lines (slug betw | 890 |  |
| Prose | PRS-T1264 | task | BTL contributions campaign, beats 17-24 of Between the Lines (slug bet | 890 |  |
| Prose | PRS-T1266 | task | ICFI chapters 4-5 | 890 |  |
| Prose | PRS-T1267 | task | ICFI chapters 6-7 | 890 |  |
| Prose | PRS-T1268 | task | ICFI chapters 8-9 | 890 |  |
| Prose | PRS-T1269 | task | ICFI chapters 10-11 | 890 |  |
| Prose | PRS-T1270 | task | ICFI chapter 12 | 890 |  |
| Prose | PRS-T911 | task | Living-world vignettes (PRS-T864): the books not covered by a per-book | 890 |  |
| ThinkTank | TT-T62 | task | Log setup | 890 |  |
| Tutor | TUT-T177 | task | Progress keyed by signed-in user | 890 |  |
| Tutor | TUT-T178 | task | Quiz user from AuthenticationState | 890 |  |
| Unity.Cursory | UC-T64 | task | Exhaustive bughunt | 890 |  |
| Unity.Rea.Ricochet | U.RICO-T62 | task | OWNER ACTION, not for agents: link Unity.Ricochet to a Unity Cloud pro | 890 |  |
| UnityRonin | U.RON-T27 | task | Command pipeline | 890 |  |
| Unreal.Playground | UNR-T45 | task | Grapple: fill in throw/reel/haul/land animation beats and timing (reop | 890 |  |
| Unreal.Shared | UNRE-T13 | task | Audit consuming projects | 890 |  |
| Auto.WebNav | AWN2-T13 | task | Consumer version script | 880 |  |
| Dissertation.ElenchusAtScale | DEAS-T19 | task | Measurement theory sources | 880 |  |
| Dissertation.SyntheticExchangeTheory | SET-T79 | task | Re-export with figures | 880 |  |
| Gadfly | GAD-T614 | task | Spanish tester validation | 880 |  |
| Gadfly | GAD-T670 | task | Re-read fast-model agreement | 880 |  |
| GridGame.Studio | GGS-T45 | task | Mirror 1.0 content rules | 880 |  |
| GridGame.Unity | GG-T2077 | task | Prologue onboarding steps | 880 |  |
| IdeaCms | IDEA-T7 | task | IdeaBase.IsUnsafeUrl (src/MindAttic.Ideas.Abstractions/Bases.cs) only  | 880 |  |
| JobHunt | JH-T43 | task | JobHunt C: cleanup | 880 |  |
| KdpPublish | KP-T4 | task | NUnit tests for bookshelf status mapping: extract MainWindow.StatusFro | 880 |  |
| MindAttic.Agency | MAT-T131 | task | C:/Program Files/Git/crossrepo on = all | 880 |  |
| MindAttic.Agency | MAT-T164 | task | Warn on wrong-account login folder | 880 |  |
| MindAttic.Components | M.COMP-T200 | task | Drag-reorder MaRowList | 880 |  |
| MindAttic.Components | M.COMP-T201 | task | GridView styles | 880 |  |
| MindAttic.Components | M.COMP-T55 | task | WPF: a virtualizing list (MaVirtualList style or control): MaList/MaRo | 880 |  |
| MindAttic.Launcher | M.LNCH-T75 | task | Scheduled Backup menu still says the nightly backup lives in 'MindAtti | 880 |  |
| MindAttic.Orchestrator | M.ORCH-T768 | task | Follow-up to M.ORCH-T763: remove the Repos-tile view model the dashboa | 880 |  |
| MindAttic.Scheduler | M.SCHD-T85 | task | Remove Azure leftovers | 880 |  |
| MindAttic.Storage | M.MDIA-T36 | task | MIGRATION.md consumer switch | 880 |  |
| MindAttic.Vault | M.VALT-T136 | task | Rewrite BIBLE for local-only Vault | 880 |  |
| Mods.MechWarrior5.SaveEditor | M5SE-T176 | task | Mercenaries edited save in game | 880 |  |
| OpenCredentials | OC-T7 | task | NUnit tests for the Db persistence facade (v2/Shared/Db.cs) over an is | 880 |  |
| ProcessLogger | PL-T44 | task | ProcessLogger C: cleanup | 880 |  |
| TaxRateCollector | TRC-T97 | task | Bughunt the state alcohol scrapers TRC-T95 left unread: Indiana, Iowa, | 880 |  |
| ThinkTank | TT-T3 | task | NUnit tests for ThinkTankService.CallProvider dispatch and auth resolu | 880 |  |
| ThinkTank | TT-T4 | task | NUnit tests for ThinkTankService prompt building (private BuildPrompt/ | 880 |  |
| ThinkTank | TT-T8 | task | NUnit tests for VotingService.VoteAsync and MapToVoterProfilesWithPsyc | 880 |  |
| Tutor | TUT-T144 | task | AppUiState (Tutor.Core/Services/AppUiState.cs) is registered AddSingle | 880 |  |
| Tutor | TUT-T180 | task | Lesson state and course per user | 880 |  |
| Unity.Cursory | UC-T76 | task | Name the successor | 880 |  |
| Unreal.Playground | UNR-T99 | task | Convert Silver Soldier asset | 880 |  |
| Gadfly | GAD-T868 | task | Live host verified | 870 |  |
| GridGame.Studio | GGS-T47 | task | tools/lesson_images.py OUT and tools/game_repo.py RES_REL still point  | 870 |  |
| IdiotProof | IP-T645 | task | Hub error OperationDispatcher | 870 |  |
| JobHunt | JH-T14 | task | Bring docs/overview.md up to date with the code and the hunt-and-rank  | 870 |  |
| KdpPublish | KP-T41 | task | KdpPublish C: cleanup | 870 |  |
| MindAttic.Authentication | M.AUTH-T63 | task | Revert MaMfaSetup's 6 OTP boxes back to one plain text field -- too ma | 870 |  |
| MindAttic.Components | M.COMP-T191 | task | Dropdown items hide checked state | 870 |  |
| MindAttic.Components | M.COMP-T59 | task | Add a real right-click context menu WPF control (e.g. MindAttic.Compon | 870 |  |
| MindAttic.Launcher | M.LNCH-T216 | task | Remove the Azure menu | 870 |  |
| MindAttic.Orchestrator | M.ORCH-T2367 | task | Week-run report command | 870 |  |
| Mods.MechWarrior5.SaveEditor | M5SE-T163 | task | MW5 SaveEditor on R: | 870 |  |
| OpenCredentials | OC-T5 | task | NUnit tests for Scraper notify-pass selection and remediation recheck  | 870 |  |
| OpenCredentials | OC-T6 | task | NUnit tests for GitHubClient HTTP handling (v2/Shared/GitHubClient.cs) | 870 |  |
| OpenCredentials | OC-T8 | task | NUnit tests for NoticeService template rendering and issue path (v2/Sh | 870 |  |
| Prose | PRS-T1168 | task | GLMZ entity-tag backfill | 870 |  |
| Prose | PRS-T1186 | task | Vultures at the Door (VATD): 36 beats have a stale Description after t | 870 |  |
| Prose | PRS-T1260 | task | Entity auto-tagger false positives on common-word aliases: 'Five' (in  | 870 |  |
| Prose | PRS-T1261 | task | Ezra Vance pronoun conflict in Standing Contract: the character record | 870 |  |
| TaxRateCollector | TRC-T116 | task | Excise rows in exports | 870 |  |
| KdpPublish | KP-T54 | task | Amazon Ember font files are committed to the repo; licence likely forb | 860 |  |
| MindAttic.Orchestrator | M.ORCH-T2335 | task | DuplicationAudit window cap | 860 |  |
| TaxRateCollector | TRC-T117 | task | Glossary Wayback truth | 860 |  |
| TaxRateCollector | TRC-T118 | task | Retire TODO.md | 860 |  |
| Dissertation.Tools | DT-T24 | task | Subtree-merge the dissertations | 800 |  |
| Dissertation.ElenchusAtScale | DEAS-T22 | task | Choose program and rules | 790 |  |
| GridGame.Unity | GG-T1571 | task | Push GG-T1565 rule drafts to Prose | 790 |  |
| IdeaCms | IDEA-T20 | task | docs/overview.md (the former README, now a generated wiki pointer per  | 790 |  |
| IdiotProof | IP-T640 | task | Backfill history gap | 790 |  |
| MindAttic.Agency | MAT-T289 | task | Spot-check publish and deploy | 790 |  |
| MindAttic.Agency | MAT-T318 | story | Mod-kind apps on R: | 790 |  |
| MindAttic.Components | M.COMP-T198 | task | Test projects on NUnit | 790 |  |
| MindAttic.Legion | M.LEGN-T117 | story | Document input tests | 790 |  |
| MindAttic.Legion | M.LEGN-T118 | story | DI registration tests | 790 |  |
| MindAttic.Media.Capture | M.CAPT-T228 | task | MindAttic.Media.Capture on R: | 790 |  |
| MindAttic.Vault | M.VALT-T138 | task | Vault.Desktop Credentials tab leaves a file beside the credential file | 790 |  |
| MindAttic.Vault | M.VALT-T142 | task | EqualTabWidths no longer re-applies when one tab outgrows the rest (Eq | 790 |  |
| Mods.RogueTrader.Overwatch | RTO-T137 | task | Rogue Trader header art | 790 |  |
| Prose | PRS-T1111 | task | GLMZ Biomass canon check | 790 |  |
| Prose | PRS-T1117 | task | Transport canon gaps | 790 |  |
| Prose | PRS-T1189 | task | Finish the approved weave (PRS-T1188 remainder): (1) biomass-weave.md  | 790 |  |
| SpaceGod.Unreal | US-T941 | task | Find and fix the stale-index cs::List that throws roles.exception 'ind | 790 |  |
| TaxRateCollector | TRC-T3 | task | NUnit tests for CensusJurisdictionImportService (Infrastructure/Servic | 790 |  |
| TaxRateCollector | TRC-T4 | task | NUnit tests for ZipImportService (Infrastructure/Services/ZipImportSer | 790 |  |
| TaxRateCollector | TRC-T5 | task | NUnit tests for SstTaxonomyImportService.WriteCategoriesAsync and Impo | 790 |  |
| Tutor | TUT-T181 | task | Register parsers in Blazor host | 790 |  |
| GridGame.Unity | GG-T2272 | task | Audit final choice screen | 780 |  |
| IdeaCms | IDEA-T105 | task | Local deployment docs | 780 |  |
| MindAttic.Deploy | M.DPLY-T72 | story | Node reads the Vault | 780 |  |
| MindAttic.Launcher | M.LNCH-T70 | task | Restart-resume that moves a Claude tab to another login (control pipe  | 780 |  |
| MindAttic.Legion | M.LEGN-T120 | story | Psychometric assessor tests | 780 |  |
| MindAttic.Legion | M.LEGN-T121 | story | Psychometrics command tests | 780 |  |
| MindAttic.Media.Capture | M.CAPT-T71 | task | Untrack worktree gitlinks | 780 |  |
| MindAttic.Orchestrator | M.ORCH-T2252 | task | Orchestrator consumers on R: | 780 |  |
| MindAttic.Tickets | M.TIX-T178 | task | Replace PromptWindow.xaml's custom Window.ShowDialog with an MaModal-h | 780 |  |
| MindAttic.Vault | M.VALT-T143 | task | MindAttic.Vault.Ecosystem.Tests parse settings files with JsonNode.Par | 780 |  |
| Prose | PRS-T1185 | task | LUKE transfiguration beat 12cc303e has a stray 'Wait, actually -' in i | 780 |  |
| Prose | PRS-T983 | task | GLMZ doc AI + Null Crow | 780 |  |
| TaxRateCollector | TRC-T6 | task | NUnit tests for the scrape background services ScrapeWorkerService and | 780 |  |
| TaxRateCollector | TRC-T7 | task | NUnit tests for the Worker project ScrapeJobWorker and MonthlySchedule | 780 |  |
| Tutor | TUT-T183 | task | Show build stage progress | 780 |  |
| Unity.Rea.Ricochet | U.RICO-T164 | task | OWNER ACTION, not for agents: add the UNITY_LICENSE (or UNITY_SERIAL + | 780 |  |
| Unreal.Playground | UNR-T127 | task | Unreal.Playground on R: | 780 |  |
| GridGame.Unity | GG-T2235 | task | OWNER: generate advisor portraits | 770 |  |
| MindAttic.Components | M.COMP-T259 | task | README current state | 770 |  |
| MindAttic.Deploy | M.DPLY-T74 | story | Plain modes tested | 770 |  |
| MindAttic.Legion | M.LEGN-T123 | story | Top-level dispatch tests | 770 |  |
| MindAttic.Orchestrator | M.ORCH-T2422 | task | Remove the Azure SQL probe | 770 |  |
| MindAttic.Relay | M.RLY-T105 | story | Key-value buckets | 770 |  |
| TaxRateCollector | TRC-T8 | task | NUnit tests for DemoSubscriberSeeder (Infrastructure/Seeding/DemoSubsc | 770 |  |
| TaxRateCollector | TRC-T9 | task | NUnit tests for Blazor services ViewAsService and EfCoreSink (TaxRateC | 770 |  |
| Unreal.Playground | UNR-T147 | task | Remove unused pre-pivot classes | 770 |  |
| MindAttic.Relay | M.RLY-T107 | story | Relay health page | 760 |  |
| Unreal.Playground | UNR-T148 | task | Rewrite DESIGN.md | 760 |  |
| MindAttic.Legion | M.LEGN-T135 | story | Apps test against a fake provider | 700 |  |
| GridGame.Unity | GG-T1291 | task | OWNER: review bonds design | 690 |  |
| MindAttic.Legion | M.LEGN-T126 | story | Docs match 29 | 690 |  |
| GridGame.Unity | GG-T1381 | task | OWNER: publish bond texts in Prose | 680 |  |
| MindAttic.Agency | MAT-T459 | story | Owner signs off hosting | 680 |  |
| MindAttic.Scheduler | M.SCHD-T129 | story | Docs match 1.1 | 680 |  |
| MindAttic.Scheduler | M.SCHD-T130 | story | Owner signs off 1.1 | 680 |  |
| Tutor | TUT-T67 | task | Queue state tests | 680 |  |
| Tutor | TUT-T74 | task | Queue service tests | 680 |  |
| Prose | PRS-T1059 | task | KDP check_checkbox misses React boxes | 670 |  |
| Prose | PRS-T1065 | task | get_page_status misses KDP popovers | 670 |  |
| Tutor | TUT-T72 | task | UserProgressService tests | 670 |  |
| Tutor | TUT-T73 | task | CertificateService tests | 670 |  |
| MindAttic.Tickets | M.TIX-T417 | task | Name the global login in Assign to | 660 |  |
| MindAttic.Tickets | M.TIX-T418 | task | tickets note stdin dash broken | 660 |  |
| MindAttic.Tickets | M.TIX-T419 | task | TicketCliTests.Sync_with_no_ticketed_change_opens_a_closed_chore_ticke | 660 |  |
| MindAttic.Tickets | M.TIX-T421 | task | Tickets Desktop tests fail on main with InvalidCastException (DBNull c | 660 |  |
| Tutor | TUT-T78 | task | CoursePackage tests | 660 |  |
| Dissertation.NestedHierarchyAbstraction | DNHA-T29 | story | Owner sign-off | 600 |  |
| GridGame.Unity | GG-T1414 | task | OWNER: approve Summon numbers | 590 |  |
| MindAttic.Authentication | M.AUTH-T127 | story | Institution single sign-on | 590 |  |
| MindAttic.Relay | M.RLY-T120 | story | Operator key backup | 590 |  |
| GridGame.Unity | GG-T1439 | task | OWNER: legal review of in-game purchase rules | 580 |  |
| GridGame.Unity | GG-T1445 | task | OWNER: prices and new store products | 580 |  |
| MindAttic.Agency | MAT-T456 | story | Same-session status wakeups | 580 |  |
| MindAttic.Launcher | M.LNCH-T222 | story | Backup, Commit and Settings smoke | 580 |  |
| MindAttic.Launcher | M.LNCH-T223 | story | Tickets menu tested | 580 |  |
| MindAttic.Orchestrator | M.ORCH-T2480 | story | Schema-checked handoffs | 580 |  |
| MindAttic.Orchestrator | M.ORCH-T2481 | story | Goal ancestry and constitution | 580 |  |
| MindAttic.Relay | M.RLY-T122 | story | relay creds revoke | 580 |  |
| MindAttic.Tickets | M.TIX-T528 | story | View shows links and history | 580 |  |
| MindAttic.Tickets | M.TIX-T532 | story | tickets waterfall command | 575 |  |
| MindAttic.Tickets | M.TIX-T535 | story | Spec tree section rendered from the plan | 575 |  |
| GridGame.Unity | GG-T2227 | task | Vendor screen device audit | 570 |  |
| GridGame.Unity | GG-T2231 | task | Dialogue tiles device audit | 570 |  |
| MindAttic.Agency | MAT-T461 | story | Owner signs off parity | 570 |  |
| MindAttic.Launcher | M.LNCH-T225 | story | host exit codes | 570 |  |
| MindAttic.Launcher | M.LNCH-T226 | story | commit over a temp repo | 570 |  |
| MindAttic.Orchestrator | M.ORCH-T2483 | story | Unit event log | 570 |  |
| MindAttic.Orchestrator | M.ORCH-T2484 | story | Failure ladder and quarantine | 570 |  |
| MindAttic.Relay | M.RLY-T124 | story | Device key | 570 |  |
| MindAttic.Launcher | M.LNCH-T228 | story | Docs match 1.1 | 560 |  |
| MindAttic.Launcher | M.LNCH-T229 | story | Owner signs off 1.1 | 560 |  |
| MindAttic.Tickets | M.TIX-T537 | story | Claims carry an agent identity | 500 |  |
| MindAttic.Tickets | M.TIX-T539 | story | Filing names a parent | 500 |  |
| MindAttic.Orchestrator | M.ORCH-T2487 | story | One admission check | 490 |  |
| MindAttic.Orchestrator | M.ORCH-T2488 | story | Managed CLI pool | 490 |  |
| MindAttic.Orchestrator | M.ORCH-T2490 | story | Waves and soft file claims | 480 |  |
| MindAttic.Orchestrator | M.ORCH-T2491 | story | Proof before close | 480 |  |
| MindAttic.Orchestrator | M.ORCH-T2492 | story | Two-stage review and bisect | 480 |  |
| MindAttic.Relay | M.RLY-T135 | story | Hub service | 480 |  |
| GridGame.Unity | GG-T1541 | task | OWNER: Legal details and sign-off | 470 |  |
| GridGame.Unity | GG-T1545 | task | OWNER: Pick crash reporting service | 470 |  |
| MindAttic.Orchestrator | M.ORCH-T2494 | story | Pause and resume | 470 |  |
| MindAttic.Orchestrator | M.ORCH-T2495 | story | Restart report and stall rules | 470 |  |
| MindAttic.Relay | M.RLY-T138 | story | Spoke link supervision | 470 |  |
| GridGame.Unity | GG-T1524 | task | OWNER: Play developer account | 460 |  |
| GridGame.Unity | GG-T1525 | task | OWNER: Android upload keystore | 460 |  |
| GridGame.Unity | GG-T1552 | task | OWNER: Launch languages and countries | 460 |  |
| GridGame.Unity | GG-T1151 | task | Player crashed (UnityPlayer, after Capture stopped) in Camp while foll | 450 |  |
| MindAttic.Orchestrator | M.ORCH-T2498 | story | Job budget | 390 |  |
| MindAttic.Relay | M.RLY-T142 | story | Presence and meters | 390 |  |
| MindAttic.Orchestrator | M.ORCH-T2500 | story | Jobs view | 380 |  |
| MindAttic.Relay | M.RLY-T145 | story | Terminal frames over Relay | 380 |  |
| MindAttic.Orchestrator | M.ORCH-T2502 | story | Release 2.0 | 370 |  |
| MindAttic.Relay | M.RLY-T151 | story | Ticket event stream | 290 |  |
| MindAttic.Orchestrator | M.ORCH-T2508 | story | Runtime adapters | 280 |  |
| MindAttic.Relay | M.RLY-T156 | story | Claim and lease | 280 |  |
| MindAttic.Orchestrator | M.ORCH-T2510 | story | Route to the best expert | 270 |  |
| MindAttic.Orchestrator | M.ORCH-T2511 | story | Lessons and knowledge packs | 270 |  |
| MindAttic.Relay | M.RLY-T160 | story | Central pacing policy | 270 |  |
| MindAttic.Orchestrator | M.ORCH-T2513 | story | Triage new tickets | 260 |  |
| MindAttic.Orchestrator | M.ORCH-T2516 | story | Repo graph | 190 |  |
| MindAttic.Orchestrator | M.ORCH-T2517 | story | Contract-first units | 190 |  |
| MindAttic.Relay | M.RLY-T165 | story | Hub deploy | 190 |  |
| MindAttic.Relay | M.RLY-T167 | story | Key rotation and limits | 190 |  |
| MindAttic.Relay | M.RLY-T168 | story | Skew and chaos | 190 |  |
| MindAttic.Orchestrator | M.ORCH-T2519 | story | Integration gate and workspace board | 180 |  |
| MindAttic.Orchestrator | M.ORCH-T2521 | story | Release 3.0 | 170 |  |
| AssetForge | AF-T29 | ? | MS-164 check #2 (exists) fails: assetforge installed at R:\MindAttic\A | 0 |  |
| MindAttic.Agency | MAT-T323 | feature | Per-repo charters and docs | 0 |  |
| MindAttic.Agency | MAT-T325 | feature | Resume under control | 0 |  |
| MindAttic.Docs | MAD-T21 | ? | MS-165 check #1 (exists) fails: The wiki page MindAttic.Docs exists | 0 |  |
| MindAttic.Docs | MAD-T22 | ? | MS-165 check #2 (exists) fails: The hub front page links ECOSYSTEM and | 0 |  |

### Wave 1

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T1725 | task | Map nodes and labels | 1090 | GG-T1724 |
| MindAttic.Relay | M.RLY-T39 | task | Pinned server download | 1090 | M.RLY-T91 |
| MindAttic.Vault | M.VALT-T206 | task | Verify catalog cells live | 1090 | M.VALT-T205 |
| MindAttic.Vault | M.VALT-T207 | task | Generic probe with overrides | 1080 | M.VALT-T205 |
| Dissertation.ElenchusAtScale | DEAS-T15 | task | Draft Chapter 7 decisions | 990 | DEAS-T14 |
| Formicarium | FOR-T40 | task | Formicarium on R: | 990 | FOR-T44 |
| GridGame.Studio | GGS-T35 | task | GridGame.Studio on run menu | 990 | MAT-T289 |
| Hardware.ChiMesh | HCM-T7 | task | Document the secured channel | 990 | HCM-T6 |
| Hardware.Claudia | HC-T7 | task | Order default-build parts | 990 | HC-T6 |
| IdeaCms | IDEA-T90 | task | IdeaCms C: cleanup | 990 | IDEA-T89 |
| MindAttic.Agency | MAT-T341 | task | Sync mirror to zero drift | 990 | MAT-T217, MAT-T253, MAT-T340 |
| MindPuck.Unreal | MIN-T8 | task | MindPuck.Unreal on run menu | 990 | MAT-T289 |
| Mods.RogueTrader.Shared | RTS-T19 | task | Verify consumers and tag v1.0.0 | 990 | RTS-T20 |
| OpenCredentials | OC-T20 | task | docs/overview.md (the former README) and docs/BIBLE.md say the databas | 990 | OC-T52 |
| Prose | PRS-T1286 | task | README and docs on LocalDB | 990 | PRS-T1136, PRS-T1408 |
| RusNet | RN-T20 | task | RusNet on shared run menu | 990 | MAT-T289 |
| TaxRateCollector | TRC-T114 | task | Remove Azure leftovers | 990 | TRC-T58 |
| TaxRateCollector | TRC-T59 | task | LocalDB data move | 990 | TRC-T58 |
| Unreal.Playground | UNR-T143 | task | Pause menu | 990 | UNR-T142 |
| Auto.WebNav | AWN2-T11 | task | Tag v5.0.0 | 980 | AWN2-T10 |
| Corobs | COR-T62 | task | Run full matrix and fix failures | 980 | COR-T61 |
| IdiotProof | IP-T635 | task | Enable Haiku classification | 980 | IP-T634 |
| JoyceFit | JF-T32 | task | Regenerate QR and PRINT PDFs | 980 | JF-T31 |
| MindAttic.Components | M.COMP-T119 | task | MaStatCard/MaSmallStat (Theme.xaml:334) hard-codes Height=74, which cl | 980 | M.COMP-T255 |
| MindAttic.Components | M.COMP-T256 | task | Command button presets | 980 | M.COMP-T255 |
| MindAttic.Components | M.COMP-T258 | task | Pill and pin toggle presets | 980 | M.COMP-T255 |
| MindAttic.Deploy | M.DPLY-T49 | task | Clean deploy dry runs | 980 | M.DPLY-T18, M.DPLY-T19, M.DPLY-T48 |
| MindAttic.Launcher | M.LNCH-T146 | task | Launcher C: cleanup | 980 | M.LNCH-T150 |
| MindAttic.Relay | M.RLY-T42 | task | Client connection and DI | 980 | M.RLY-T51 |
| MindAttic.Telemetry | M.TELE-T34 | task | Verify GridGame session | 980 | M.TELE-T32 |
| MindAttic.Tickets | M.TIX-T404 | task | Drop legacy planning tables | 980 | M.TIX-T405 |
| MindAttic.Vault | M.VALT-T135 | task | Delete Vault.Desktop.Azure projects | 980 | M.VALT-T126 |
| MindPuck.Web | MP-T15 | task | Real-eye check guide | 980 | MP-T14 |
| Mods.Cyberpunk2077.ShootDodge | C2SD-T84 | task | Publish to Nexus | 980 | C2SD-T82 |
| Mods.MechWarrior5.SaveEditor | M5SE-T173 | task | Publish 7.0.0 to Nexus | 980 | M5SE-T172 |
| Mods.RogueTrader.Brevity | RTB-T280 | task | Swap Nexus page images | 980 | RTB-T255 |
| OpenCredentials | OC-T62 | task | Verify local end-to-end run | 980 | OC-T52 |
| Prose | PRS-T1134 | task | Prose: apps find sibling exes relative to their own folder; retire the | 980 | PRS-T1133 |
| SpaceGod.Unreal | US-T898 | task | Fix worst fight frame cost | 980 | US-T897 |
| Unity.Multiplayer | UM-T103 | task | Consumer compile pass | 980 | UM-T94 |
| Unity.Rea.Ricochet | U.RICO-T166 | task | Autowalk (-autowalk, Game.RunAutowalk) captures the front-end rooms un | 980 | U.RICO-T167, U.RICO-T168, U.RICO-T173 |
| Unreal.Playground | UNR-T144 | task | Ending after both bosses | 980 | UNR-T142 |
| Unreal.Shared | UNRE-T12 | task | Changelog and consumers | 980 | UNRE-T13 |
| Unstuck | UNS-T39 | task | Unstuck C: cleanup | 980 | UNS-T38 |
| AssetForge | AF-T23 | task | Docs current | 970 | AF-T19, AF-T21, AF-T26 |
| GridGame.Unity | GG-T2104 | task | Texture memory ceiling | 970 | GG-T1724 |
| MediaButler | MB-T47 | task | MasterVariations regression | 970 | MB-T46 |
| MindAttic.Launcher | M.LNCH-T164 | task | Refresh README and BIBLE | 970 | M.LNCH-T163 |
| MindAttic.Psst | M.PSST-T16 | task | Bring docs/overview.md up to date with the code as it is now (what it  | 970 | M.PSST-T17, M.PSST-T30 |
| MindAttic.Psst | M.PSST-T57 | task | Refresh the BIBLE | 970 | M.PSST-T30 |
| Prose | PRS-T1411 | story | GLMZ wiki uses the shared wiki engine | 970 | DW-T12 |
| MindAttic.Docs | MAD-T20 | task | Owner sign-off: the hub | 960 | MAD-T14, MAD-T16, MAD-T18 |
| GridGame.Unity | GG-T464 | task | SFX library import | 950 | GG-T463 |
| Dissertation.ElenchusAtScale | DEAS-T43 | task | Revise ch.2-6 for dialogue | 900 | DT-T24 |
| MindAttic.Legion | M.LEGN-T130 | task | Vault-only key lookup | 900 | M.VALT-T213 |
| SpaceGod.Unreal | US-T1087 | story | Imports art through AssetForge's mesh normalisation | 900 | AF-T28 |
| Dissertation.Tools | DT-T9 | task | Fix stale names in docs | 890 | DT-T2 |
| Formicarium | FOR-T49 | task | Order parts and nest core | 890 | FOR-T48 |
| Gadfly | GAD-T665 | task | Pilot course from Erin's source material | 890 | GAD-T664 |
| GridGame.Unity | GG-T1334 | task | Apply logo and legal picks | 890 | GG-T1333 |
| Hardware.ChiMesh | HCM-T14 | task | Assemble and flash node | 890 | HCM-T13 |
| IdiotProof | IP-T668 | task | Docs say local SQL | 890 | IP-T667 |
| JobHunt | JH-T34 | task | Log events and exceptions | 890 | JH-T33 |
| KdpPublish | KP-T52 | task | Vendor Prose.Core checkbox fix | 890 | PRS-T1059 |
| MindAttic.Browser | M.BRWS-T9 | task | docs/overview.md presents MindAttic.Browser 1.0 as released: status ba | 890 | M.BRWS-T10 |
| MindAttic.Export | M.EXPT-T54 | task | Pack Export 7.0.0 | 890 | M.EXPT-T25, M.EXPT-T34 |
| MindAttic.Legion | M.LEGN-T20 | task | docs/overview.md and docs/BIBLE.md describe Legion 28 as it is: versio | 890 | M.LEGN-T72 |
| MindAttic.Media.Capture | M.CAPT-T255 | task | Unity plugin reads its profile | 890 | M.CAPT-T254 |
| MindAttic.Orchestrator | M.ORCH-T2365 | task | Vault tunables: Budget and Scheduling | 890 | M.ORCH-T2364 |
| MindAttic.Tickets | M.TIX-T188 | task | Clicking an epic filters the Queue/Board views down to just that epic' | 890 | M.TIX-T405 |
| MindAttic.Web | M.WEB-T32 | task | Deploy four sites | 890 | M.WEB-T13, M.WEB-T4 |
| MindAttic.Webcam | ET-T44 | story | Worker landmarker and fps cap | 890 | ET-T30, ET-T29 |
| Mods.GTFO.EZ | G.EZ-T143 | task | Family v22 on Thunderstore | 890 | G.AWPN-T216, G.EZ-T135, GAI-T33, GAI-T48 +3 |
| Mods.RogueTrader.Overwatch | RTO-T120 | task | Cover HP regen | 890 | RTO-T119 |
| OpenCredentials | OC-T4 | task | NUnit tests for the Scraper.RunAsync scan pass (v2/Cli/Scraper.cs) usi | 890 | OC-T3 |
| Prose | PRS-T1216 | task | IxS contributions IxS unit 2 | 890 | PRS-T1215 |
| ThinkTank | TT-T63 | task | Log events | 890 | TT-T62 |
| Tutor | TUT-T179 | task | Certificate from own progress | 890 | TUT-T177 |
| Automata | AUT-T62 | task | Tag v3.0.0 | 880 | AUT-T17, AUT-T60, AUT-T20, AUT-T61 +1 |
| Dissertation.ElenchusAtScale | DEAS-T20 | task | Close remaining ledger items | 880 | DEAS-T18 |
| GridGame.Unity | GG-T2067 | task | Prologue Prose drafts | 880 | GG-T1571 |
| GridGame.Unity | GG-T2078 | task | Always-visible objective | 880 | GG-T1724, GG-T2077 |
| GridGame.Unity | GG-T2079 | task | Coach: buy, equip, use a potion | 880 | GG-T2077 |
| GridGame.Unity | GG-T2080 | task | Coach: learn and use Sunder | 880 | GG-T2077 |
| GridGame.Unity | GG-T2081 | task | Coach: learn and cast Bolt | 880 | GG-T2077 |
| GridGame.Unity | GG-T2137 | task | Prologue place cards: Name and Lore (place: description texts via pros | 880 | GG-T1743 |
| IdiotProof | IP-T652 | task | IdiotProof publish on deploy-lib | 880 | MAT-T289 |
| JellyFinPoster | JFP-T6 | task | Bring docs/overview.md (the former README; README.md is now a generate | 880 | JFP-T14, JFP-T31, JFP-T8 |
| KdpPublish | KP-T5 | task | NUnit tests for bookshelf scan parsing: extract ScanShelfAsync's JSON  | 880 | KP-T4 |
| MindAttic.Authentication | M.AUTH-T17 | task | Bring docs/overview.md (the former README) and BIBLE section 6/7 up to | 880 | M.AUTH-T38 |
| MindAttic.Legion | M.LEGN-T58 | task | Legion on shared run menu | 880 | MAT-T289 |
| MindAttic.Log | M.LOGS-T45 | task | BIBLE covers SQL Server store | 880 | M.LOGS-T43 |
| MindAttic.Log | M.LOGS-T8 | task | MIGRATION.md is missing IdiotProof, JobHunt, TaxRateCollector and the  | 880 | M.LOGS-T43 |
| MindAttic.Webcam | ET-T46 | story | Blendshapes and iris confidence | 880 | ET-T30, ET-T29 |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T59 | task | Publish to Nexus | 880 | C2WS-T27, C2WS-T57 |
| Mods.RogueTrader.Overwatch | RTO-T133 | task | Hunker Down localization | 880 | RTO-T119 |
| TownWalker | GGC-T49 | task | Write docs/COMPARISON.md | 880 | GGC-T48, GGC-T4 |
| UnityRonin | U.RON-T28 | task | State authority and ids | 880 | U.RON-T27 |
| Unreal.Playground | UNR-T109 | task | Retarget and BP | 880 | UNR-T99 |
| GridGame.Studio | GGS-T48 | task | Rename inside GridGame.Studio | 870 | GGS-T47 |
| MindAttic.Webcam | ET-T48 | story | Gaze point and calibration | 870 | ET-T30, ET-T29 |
| Mods.MechWarrior5.SaveEditor | M5SE-T164 | task | MW5 SaveEditor C: cleanup | 870 | M5SE-T163 |
| ProcessLogger | PL-T52 | task | README limitations true | 870 | PL-T28, PL-T9 |
| GridGame.Studio | GGS-T72 | story | Uses AssetForge's clean-up and crop | 800 | AF-T26 |
| Hardware.Claudia | HC-T45 | task | Device keys from Vault | 800 | M.VALT-T217 |
| Dissertation.SyntheticExchangeTheory | SET-T80 | task | Format and export | 790 | DT-T2, SET-T75, SET-T76, SET-T77 +2 |
| GridGame.Unity | GG-T1602 | task | Push GG-T1434 Prose drafts once the Prose hub (127.0.0.1:5900) is up:  | 790 | GG-T1571 |
| JobHunt | JH-T73 | story | Jobs read into facts | 790 | JH-T4, JH-T7 |
| JobHunt | JH-T74 | story | Score on facts | 790 | JH-T4, JH-T7 |
| MindAttic.Launcher | M.LNCH-T96 | task | Codex CLIs never get OPENAI_API_KEY from Vault: ProviderCredentials lo | 790 | M.VALT-T213 |
| MindAttic.Log | M.LOGS-T60 | story | Find and group failures | 790 | M.LOGS-T43 |
| MindAttic.Media.Capture | M.CAPT-T53 | task | Redeploy waits for a recording | 790 | M.CAPT-T228 |
| MindAttic.Orchestrator | M.ORCH-T2250 | task | Orchestrator R: layout decision | 790 | MAT-T289 |
| MindAttic.Storage | M.MDIA-T54 | story | Azure project removed | 790 | M.MDIA-T36, IDEA-T213, PRS-T1408 |
| Prose | PRS-T1113 | task | Waste-dump canon entry | 790 | PRS-T1111 |
| Tutor | TUT-T182 | task | Upload a document as a resource | 790 | TUT-T181 |
| IdiotProof | IP-T641 | task | Cause-effect analysis | 780 | IP-T640 |
| JobHunt | JH-T76 | story | Prefill from my resume | 780 | JH-T4, JH-T7 |
| MindAttic.Components | M.COMP-T203 | task | CI workflow | 780 | M.COMP-T198 |
| MindAttic.Media.Capture | M.CAPT-T229 | task | Capture C: cleanup | 780 | M.CAPT-T228 |
| MindAttic.Orchestrator | M.ORCH-T2253 | task | Orchestrator C: cleanup | 780 | M.ORCH-T2252 |
| MindAttic.Tickets | M.TIX-T180 | task | Rebuild NewTicketWindow as MaModal content instead of its own Window,  | 780 | M.TIX-T178 |
| Prose | PRS-T1125 | task | GLMZ no longer SpaceGod | 780 | PRS-T1111 |
| Tutor | TUT-T184 | task | Cancel and retry a build | 780 | TUT-T183 |
| GridGame.Unity | GG-T2236 | task | Frame and wire portraits | 770 | GG-T2235 |
| MindAttic.Orchestrator | M.ORCH-T2423 | task | Remove Azure menu, export and kickstart | 770 | M.ORCH-T2422 |
| MindAttic.Relay | M.RLY-T109 | story | Ship Relay 1.1 | 750 | M.RLY-T107 |
| JobHunt | JH-T79 | story | Tailored resume and letter | 690 | JH-T4, JH-T7 |
| JobHunt | JH-T80 | story | No invented facts | 690 | JH-T4, JH-T7 |
| JobHunt | JH-T81 | story | My edits are kept | 690 | JH-T4, JH-T7 |
| JobHunt | JH-T83 | story | Owner signs off 2.0 | 680 | JH-T4, JH-T7 |
| MindAttic.Agency | MAT-T452 | story | Kimi and agy deny enforcement | 590 | MAT-T459 |
| MindAttic.Agency | MAT-T453 | story | Codex subagent and notification events | 590 | MAT-T459 |
| MindAttic.Launcher | M.LNCH-T219 | story | Pure tab spec | 590 | M.LNCH-T150 |
| MindAttic.Orchestrator | M.ORCH-T2477 | story | Start a job from a goal | 590 | M.ORCH-T2367 |
| MindAttic.Orchestrator | M.ORCH-T2478 | story | First pipelines | 590 | M.ORCH-T2367 |
| MindAttic.Relay | M.RLY-T125 | story | Enrollment API | 570 | M.RLY-T124 |
| GridGame.Unity | GG-T1163 | task | GridGame.Unity on run menu | 490 | MAT-T289 |
| GridGame.Unity | GG-T1528 | task | OWNER: Play API service account | 490 | GG-T1524 |
| MindAttic.Relay | M.RLY-T136 | story | Device enrollment pages | 480 | M.RLY-T135 |
| GridGame.Unity | GG-T1542 | task | Host privacy, terms and support pages | 470 | GG-T1541 |
| MindAttic.Relay | M.RLY-T139 | story | Hub CLI and chip | 470 | M.RLY-T138 |
| GridGame.Unity | GG-T1526 | task | OWNER: Play app record and first upload | 460 | GG-T1524, GG-T1525 |
| MindAttic.Relay | M.RLY-T143 | story | Org view across machines | 390 | M.RLY-T142 |
| MindAttic.Relay | M.RLY-T146 | story | Grants by auth callout | 380 | M.RLY-T145 |
| MindAttic.Relay | M.RLY-T148 | story | Team Wall through the hub | 380 | M.RLY-T145 |
| MindAttic.Orchestrator | M.ORCH-T2505 | story | Capability table | 290 | M.ORCH-T2502 |
| MindAttic.Orchestrator | M.ORCH-T2506 | story | Cross-vendor review | 290 | M.ORCH-T2502 |
| MindAttic.Relay | M.RLY-T152 | story | Spoke replica | 290 | M.RLY-T151 |
| MindAttic.Relay | M.RLY-T157 | story | Renewal and fencing | 280 | M.RLY-T156 |
| MindAttic.Relay | M.RLY-T161 | story | Allowance split per device | 270 | M.RLY-T160 |
| MindAttic.Relay | M.RLY-T166 | story | Backups and restore | 190 | M.RLY-T165 |
| MindAttic.Relay | M.RLY-T170 | story | Ship Relay 3.0 | 180 | M.RLY-T168 |

### Wave 2

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T1726 | task | Party markers | 1090 | GG-T1725 |
| GridGame.Unity | GG-T2053 | task | Map markers and legend | 1090 | GG-T1725 |
| MindAttic.Relay | M.RLY-T40 | task | Server config and TLS | 1090 | M.RLY-T39 |
| MindAttic.Vault | M.VALT-T208 | task | Plain-words diagnosis | 1080 | M.VALT-T207 |
| MindAttic.Vault | M.VALT-T209 | task | Balances where providers expose them | 1080 | M.VALT-T207 |
| Tutor | TUT-T301 | task | Keys from Vault, failover in Legion | 1060 | M.LEGN-T130, M.LEGN-T133, M.VALT-T213 |
| GridGame.Studio | GGS-T36 | task | GridGame.Studio C: cleanup | 990 | GGS-T35 |
| MindAttic.Scheduler | M.SCHD-T22 | task | Point the Orchestrator.Daemon job (jobs.json, tests/install.Tests.ps1, | 990 | M.ORCH-T2250 |
| MindPuck.Unity | MPU-T10 | task | MindPuck.Unity on run menu | 990 | MAT-T289, GG-T1163 |
| TaxRateCollector | TRC-T60 | task | Docs update | 990 | TRC-T114, TRC-T58, TRC-T59 |
| Dissertation.ElenchusAtScale | DEAS-T16 | task | Draft Chapter 8 | 980 | DEAS-T15 |
| GridGame.Studio | GGS-T43 | task | Docs name the R: deploy | 980 | GGS-T35 |
| Hardware.Claudia | HC-T9 | task | Teach and probe WonderEcho | 980 | HC-T7 |
| MindAttic.Components | M.COMP-T257 | task | Tile and stat presets | 980 | M.COMP-T119, M.COMP-T255 |
| MindAttic.Relay | M.RLY-T67 | task | Publish and subscribe | 980 | M.RLY-T42 |
| Mods.MechWarrior5.SaveEditor | M5SE-T174 | task | Verify both Nexus pages | 980 | M5SE-T173 |
| Prose | PRS-T1174 | task | Prose C: cleanup | 980 | PRS-T1133, PRS-T1134 |
| RusNet | RN-T21 | task | RusNet C: cleanup | 980 | RN-T20 |
| TaxRateCollector | TRC-T99 | task | TaxRateCollector on R: | 980 | M.LEGN-T58 |
| ThinkTank | TT-T81 | task | ThinkTank on R: | 980 | M.LEGN-T58 |
| Unity.Cursory | UC-T68 | task | Unity.Cursory on R: | 980 | GG-T1163 |
| Unity.Rea.Ricochet | U.RICO-T165 | task | End-to-end port verification (re-run after U.RICO-T161's gap tickets): | 980 | U.RICO-T166, U.RICO-T167, U.RICO-T168, U.RICO-T173 |
| AssetForge | AF-T24 | task | Owner sign-off: real art | 970 | AF-T23 |
| GridGame.Unity | GG-T2105 | task | OWNER: on-phone perf check | 970 | GG-T2103, GG-T2104 |
| IdiotProof | IP-T636 | task | Paper shadow comparison | 970 | IP-T635 |
| MindAttic.Deploy | M.DPLY-T12 | task | docs/overview.md and docs/BIBLE.md describe the post-Azure tool: root  | 970 | M.DPLY-T13, M.DPLY-T49 |
| Prose | PRS-T1405 | task | LLM calls through Legion | 970 | M.LEGN-T130 |
| Prose | PRS-T1407 | task | Logging through MindAttic.Log | 970 | M.LOGS-T60 |
| Corobs | COR-T63 | task | Bump all manifests to 1.0.0 | 890 | COR-T62 |
| Gadfly | GAD-T666 | task | Pilot: five real voice sessions | 890 | GAD-T665 |
| Hardware.ChiMesh | HCM-T15 | task | Provision and healthcheck | 890 | HCM-T14, HCM-T6 |
| Hardware.Claudia | HC-T13 | task | Run installer on real Pi | 890 | HC-T45, HC-T7 |
| JobHunt | JH-T35 | task | Log tests | 890 | JH-T33, JH-T34 |
| MindAttic.Media.Capture | M.CAPT-T256 | task | Unreal plugin reads its profile | 890 | M.CAPT-T255 |
| MindAttic.Orchestrator | M.ORCH-T2366 | task | Vault tunables: Activity, Status, rest | 890 | M.ORCH-T2365 |
| MindAttic.Vault | M.VALT-T13 | task | docs/overview.md (the former README) describes the local-only system o | 890 | M.VALT-T135 |
| Mods.GTFO.EZ.AbsurdWeapons | G.AWPN-T246 | task | Ship bot beam fix | 890 | G.AWPN-T216, G.AWPN-T247, G.EZ-T143 |
| Mods.RogueTrader.Overwatch | RTO-T121 | task | Hunker Deflection buff | 890 | RTO-T120 |
| Prose | PRS-T1217 | task | IxS contributions IxS unit 3 | 890 | PRS-T1216 |
| TaxRateCollector | TRC-T115 | task | Import and count the corpus | 890 | TRC-T58, TRC-T59 |
| ThinkTank | TT-T64 | task | Unhandled exceptions and tests | 890 | TT-T63 |
| Unity.Multiplayer | UM-T104 | task | Cut release 3 | 890 | UM-T103, UM-T94 |
| Unity.Rea.Chain | U.CHN-T118 | task | Unity.Rea.Chain on R: | 890 | GG-T1163 |
| Unity.Rea.Hare | U.HARE-T137 | task | Unity.Rea.Hare on R: | 890 | GG-T1163 |
| Unity.Rea.Incognito | U.INC-T62 | task | Unity.Rea.Incognito on R: | 890 | GG-T1163 |
| Unity.Rea.Overworld | U.OVW-T108 | task | Unity.Rea.Overworld on R: | 890 | GG-T1163 |
| Unity.Rea.ProjectVania | U.VAN-T45 | task | Unity.Rea.ProjectVania on R: | 890 | GG-T1163 |
| Unity.Rea.QuickDuel | UQD-T102 | task | QuickDuel Debug and Release verified | 890 | GG-T1163 |
| Dissertation.Tools | DT-T10 | task | CHANGELOG and v1.0.0 | 880 | DT-T2, DT-T9 |
| Formicarium | FOR-T51 | task | Flash firmware to ESP32 | 880 | FOR-T49 |
| GridGame.Unity | GG-T2068 | task | OWNER: publish prologue texts | 880 | GG-T2067 |
| GridGame.Unity | GG-T2082 | task | Skip the prologue | 880 | GG-T2079, GG-T2080, GG-T2081 |
| IdiotProof | IP-T653 | task | IdiotProof run menu and consumers | 880 | IP-T652 |
| MediaButler | MB-T69 | task | Release 5.0.0 docs | 880 | MB-T39, MB-T4, MB-T42, MB-T46 +3 |
| MindAttic.Export | M.EXPT-T56 | task | Re-export SET on 7.0.0 | 880 | M.EXPT-T54 |
| UnityRonin | U.RON-T29 | task | Session seam | 880 | U.RON-T28, U.RON-T27 |
| Unreal.Playground | UNR-T110 | task | ASoulsMonster subclass | 880 | UNR-T109 |
| Unreal.Shared | UNRE-T14 | task | Tag v1.0.0 | 880 | UNRE-T12, UNRE-T5 |
| Formicarium | FOR-T54 | task | Cut and weld the column | 870 | FOR-T49 |
| MindAttic.Authentication | M.AUTH-T68 | task | Pack the proven release | 860 | M.AUTH-T17, M.AUTH-T4, M.AUTH-T5, M.AUTH-T11 +8 |
| MindAttic.Webcam | ET-T50 | story | Ship Webcam 1.1.0 | 860 | ET-T44, ET-T46, ET-T48, ET-T30 +1 |
| OpenCredentials | OC-T68 | task | Docs match the verified 1.0 | 860 | OC-T3, OC-T4, OC-T5, OC-T6 +3 |
| Dissertation.SyntheticExchangeTheory | SET-T81 | task | Submit manuscript | 790 | SET-T80 |
| MindAttic.Web | M.WEB-T63 | story | Every theme and profile covered | 790 | M.WEB-T4, M.WEB-T13, M.WEB-T32 |
| MindAttic.Web | M.WEB-T64 | story | Exports covered | 790 | M.WEB-T4, M.WEB-T13, M.WEB-T32 |
| MindAttic.Web | M.WEB-T65 | story | Host allow-list during use | 790 | M.WEB-T4, M.WEB-T13, M.WEB-T32 |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T71 | story | Web zip | 790 | C2WS-T59 |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T72 | story | Dive into swing | 790 | C2WS-T59 |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T73 | story | Web wings | 790 | C2WS-T59 |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T74 | story | Corner whip | 790 | C2WS-T59 |
| TownWalker | GGC-T82 | story | Fuel drives the choice | 790 | GGC-T49 |
| TownWalker | GGC-T83 | story | Haul refills the tank | 790 | GGC-T49 |
| Unity.Rea.Ricochet | U.RICO-T174 | task | Unity.Rea.Ricochet on R: | 790 | GG-T1163 |
| MindAttic.Components | M.COMP-T204 | task | Publish CI gate | 780 | M.COMP-T203, M.COMP-T198 |
| MindAttic.Log | M.LOGS-T62 | story | Log 5.0 released | 780 | M.LOGS-T60 |
| MindAttic.Storage | M.MDIA-T56 | story | Storage 2.0.0 released | 780 | M.MDIA-T54, IDEA-T213, PRS-T1408 |
| MindAttic.Web | M.WEB-T67 | story | Playbook link and anchor checker | 780 | M.WEB-T4, M.WEB-T13, M.WEB-T32 |
| MindAttic.Web | M.WEB-T68 | story | HTML validity and dead links | 780 | M.WEB-T4, M.WEB-T13, M.WEB-T32 |
| IdeaCms | IDEA-T204 | story | Automated theme contrast test | 690 | IDEA-T89, IDEA-T90, IDEA-T104, IDEA-T88 +6 |
| MindAttic.Relay | M.RLY-T112 | story | Offline prototype | 690 | M.RLY-T109 |
| SpaceGod.Unreal | US-T1008 | story | Shared Fly-this fight | 690 | US-T897, US-T898, US-T993, US-T1003 +3 |
| SpaceGod.Unreal | US-T1010 | story | Rewind in a shared fight | 690 | US-T897, US-T898, US-T993, US-T1003 +3 |
| TownWalker | GGC-T88 | story | Iso as the main view | 690 | GGC-T49 |
| TownWalker | GGC-T89 | story | Route map overview | 690 | GGC-T49 |
| IdeaCms | IDEA-T206 | story | Inline theme tag override | 680 | IDEA-T89, IDEA-T90, IDEA-T104, IDEA-T88 +6 |
| SpaceGod.Unreal | US-T1012 | story | Shipping co-op smoke | 680 | US-T897, US-T898, US-T993, US-T1003 +3 |
| IdeaCms | IDEA-T208 | story | Brochure as data page | 670 | IDEA-T89, IDEA-T90, IDEA-T104, IDEA-T88 +6 |
| MindAttic.Tickets | M.TIX-T385 | task | Tickets C: cleanup | 670 | M.TIX-T404, M.TIX-T188, M.TIX-T405, M.TIX-T178 +5 |
| IdeaCms | IDEA-T210 | story | Paste images as assets | 660 | IDEA-T89, IDEA-T90, IDEA-T104, IDEA-T88 +6 |
| IdeaCms | IDEA-T212 | story | IdeaCms 1.1 release | 650 | IDEA-T89, IDEA-T90, IDEA-T104, IDEA-T88 +6 |
| JobHunt | JH-T86 | story | Questions first | 590 | JH-T83 |
| JobHunt | JH-T87 | story | Apply with a dry run | 590 | JH-T83 |
| JobHunt | JH-T88 | story | Daily cap | 590 | JH-T83 |
| MindAttic.Launcher | M.LNCH-T220 | story | Provider picker tested | 590 | M.LNCH-T219, M.LNCH-T150 |
| Tutor | TUT-T236 | story | Continue where I left off | 590 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T237 | story | Course catalogue and first run | 590 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| MindAttic.Agency | MAT-T455 | story | Research on non-Claude logins | 580 | MAT-T452 |
| Tutor | TUT-T239 | story | Lesson tree with locks and marks | 580 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T240 | story | Mastery on the graph and a progress page | 580 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| MindAttic.Relay | M.RLY-T126 | story | Auth callout | 570 | M.RLY-T125 |
| Tutor | TUT-T242 | story | Due-today review quiz | 570 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T243 | story | Day streak | 570 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| GridGame.Unity | GG-T1164 | task | GridGame C: cleanup | 490 | GG-T1163 |
| JobHunt | JH-T91 | story | Status from LinkedIn | 490 | JH-T83 |
| JobHunt | JH-T92 | story | Outcomes and export | 490 | JH-T83 |
| Tutor | TUT-T246 | story | Streaming replies | 490 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T247 | story | Chat survives tab changes | 490 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| GridGame.Unity | GG-T2258 | task | GitHub repo renames | 480 | GGS-T48 |
| JobHunt | JH-T94 | story | Daily hunt | 480 | JH-T83 |
| Tutor | TUT-T249 | story | Varied exam attempts | 480 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T250 | story | Grading that resists tricks | 480 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T251 | story | Abandon a quiz | 480 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| GridGame.Unity | GG-T1543 | task | Settings About and privacy section | 470 | GG-T1542 |
| JobHunt | JH-T96 | story | Owner signs off 3.0 | 470 | JH-T83 |
| GridGame.Unity | GG-T1527 | task | OWNER: Play closed test, 12 testers x 14 days | 460 | GG-T1526 |
| Tutor | TUT-T254 | story | Printable certificate | 390 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T255 | story | Verifiable certificate | 390 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T256 | story | My certificates | 390 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| MindAttic.Relay | M.RLY-T147 | story | Consent for interact | 380 | M.RLY-T146 |
| Tutor | TUT-T258 | story | Email invitations | 380 | M.AUTH-T124, TUT-T177, TUT-T178, TUT-T179 +2 |
| Tutor | TUT-T259 | story | Export a browser-built course | 380 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T296 | story | Fit and finish for 2.0 | 370 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| Tutor | TUT-T297 | story | Docs current and owner sign-off for 2.0 | 370 | TUT-T177, TUT-T178, TUT-T179, TUT-T144 +1 |
| MindAttic.Relay | M.RLY-T153 | story | Ticket commands | 290 | M.RLY-T152 |
| MindAttic.Relay | M.RLY-T158 | story | Join-mode next --claim | 280 | M.RLY-T157 |
| MindAttic.Relay | M.RLY-T162 | story | Opt-in remote dispatch | 270 | M.RLY-T161 |

### Wave 3

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| MindAttic.Relay | M.RLY-T41 | task | Status and uninstall | 1090 | M.RLY-T40 |
| GridGame.Unity | GG-T2055 | task | Quests on the map | 1080 | GG-T2053 |
| MindAttic.Relay | M.RLY-T69 | task | creds issue and list | 1080 | M.RLY-T40 |
| MindAttic.Vault | M.VALT-T210 | task | Keys and credits screen | 1070 | M.VALT-T208 |
| MindAttic.Vault | M.VALT-T214 | task | Remove off-Vault machine keys | 1060 | M.LEGN-T130, M.VALT-T213, PRS-T1405 |
| Hardware.Claudia | HC-T10 | task | Record WonderEcho findings | 980 | HC-T9 |
| MindAttic.Relay | M.RLY-T68 | task | Request, serve, KV | 980 | M.RLY-T67 |
| Unity.Cursory | UC-T69 | task | Unity.Cursory C: cleanup | 980 | UC-T68, M.LNCH-T146 |
| Unity.Rea.Chain | U.CHN-T126 | task | Release play-through | 980 | U.CHN-T118, U.CHN-T115 |
| Unity.Rea.Hare | U.HARE-T144 | task | Release play-through | 980 | U.HARE-T137, U.HARE-T123, U.HARE-T133 |
| Unity.Rea.Incognito | U.INC-T69 | task | Release play-through | 980 | U.INC-T62, U.INC-T59 |
| Unity.Rea.Overworld | U.OVW-T115 | task | Release play-through | 980 | U.OVW-T108, U.OVW-T105 |
| Unity.Rea.ProjectVania | U.VAN-T52 | task | Release play-through | 980 | U.VAN-T45, U.VAN-T44 |
| Unity.Rea.QuickDuel | UQD-T109 | task | Release play-through | 980 | UQD-T102, UQD-T100 |
| Dissertation.ElenchusAtScale | DEAS-T17 | task | Final abstract | 970 | DEAS-T16 |
| IdiotProof | IP-T669 | task | Paper shadow go/no-go | 970 | IP-T636 |
| Unreal.Playground | UNR-T115 | task | Exhaustive bughunt | 970 | UNR-T142, UNR-T143, UNR-T144, UNR-T45 +3 |
| Unreal.Playground | UNR-T145 | task | Full Release playthrough | 970 | UNR-T144, UNR-T142, UNR-T143, UNR-T45 +3 |
| ThinkTank | TT-T16 | task | docs/overview.md (the former README, now a generated wiki pointer per  | 960 | TT-T80, TT-T81 |
| MindAttic.Legion | M.LEGN-T131 | task | Health check via Vault | 900 | M.VALT-T208 |
| Gadfly | GAD-T667 | task | Pilot: review sessions and file Erin's feedback tickets | 890 | GAD-T666 |
| Hardware.ChiMesh | HCM-T16 | task | Fold build notes into guide | 890 | HCM-T15 |
| Prose | PRS-T1218 | task | IxS contributions IxS unit 4 | 890 | PRS-T1217 |
| Unity.Rea.Chain | U.CHN-T119 | task | Chain C: cleanup | 890 | U.CHN-T118, M.LNCH-T146 |
| Corobs | COR-T64 | task | Tag v1.0.0 | 880 | COR-T62, COR-T63 |
| Formicarium | FOR-T52 | task | Bench bring-up of subsystems | 880 | FOR-T51 |
| GridGame.Unity | GG-T2083 | task | Harness prologue flow | 880 | GG-T2082 |
| Hardware.ChiMesh | HCM-T18 | task | Seven-day outdoor run | 880 | HCM-T15 |
| IdiotProof | IP-T654 | task | IdiotProof C: cleanup | 880 | IP-T653 |
| Unity.Multiplayer | UM-T105 | task | Publish docs for 3 | 880 | UM-T104 |
| UnityRonin | U.RON-T30 | task | BIBLE law and two-player test | 870 | U.RON-T29, U.RON-T28 |
| UnityRonin | U.RON-T5 | task | NUnit tests for SelfPlayInput's scripted duel answers staying in sync  | 870 | U.RON-T28, U.RON-T29 |
| GridGame.Studio | GGS-T56 | task | Owner signs off Studio 1.0 | 860 | GGS-T36, GGS-T43, GGS-T44, GGS-T45 +2 |
| MindAttic.Authentication | M.AUTH-T69 | task | Owner sign-off: no partial rows | 860 | M.AUTH-T68, M.AUTH-T4, M.AUTH-T5, M.AUTH-T11 +9 |
| OpenCredentials | OC-T69 | task | Owner sign-off: scan and review | 860 | OC-T62, OC-T64, OC-T68 |
| TaxRateCollector | TRC-T212 | story | 1.0 release sign-off | 860 | TRC-T106, TRC-T114, TRC-T115, TRC-T116 +13 |
| MediaButler | MB-T120 | story | Daily shows by air date | 790 | MB-T69 |
| MindAttic.Export | M.EXPT-T73 | story | Nested lists render nested | 790 | M.EXPT-T56 |
| Mods.MechWarrior5.SaveEditor | M5SE-T158 | story | Clans mod reader | 790 | M5SE-T174 |
| Mods.RogueTrader.Overwatch | RTO-T134 | task | Bump and release 7.0.0 | 790 | RTO-T106, RTO-T107, RTO-T121, RTO-T133 +2 |
| MediaButler | MB-T122 | story | Anime absolute episodes | 780 | MB-T69 |
| Mods.Cyberpunk2077.WebSlinger | C2WS-T76 | story | 2.0.0 on Nexus | 780 | C2WS-T71, C2WS-T72, C2WS-T73, C2WS-T74 |
| TownWalker | GGC-T85 | story | Stranded town | 780 | GGC-T82, GGC-T83 |
| MindAttic.Web | M.WEB-T70 | story | Stories graduate and sites ship | 770 | M.WEB-T63, M.WEB-T64, M.WEB-T65, M.WEB-T67 +4 |
| Dissertation.SyntheticExchangeTheory | SET-T98 | story | Re-align companion papers | 690 | SET-T81 |
| MediaButler | MB-T125 | story | Desktop suites on a runner | 690 | MB-T69 |
| MindAttic.Agency | MAT-T237 | story | Reusable deploy workflow | 690 | MAT-T289, TRC-T99, TT-T81, MPU-T10 +13 |
| MindAttic.Components | M.COMP-T264 | story | Idempotent build check | 690 | M.COMP-T255, M.COMP-T119, M.COMP-T256, M.COMP-T257 +12 |
| SpaceGod.Unreal | US-T1009 | story | Inhabit anything in co-op | 690 | US-T1008, US-T897, US-T898, US-T993 +4 |
| MindAttic.Components | M.COMP-T266 | story | Component specs for site components | 680 | M.COMP-T255, M.COMP-T119, M.COMP-T256, M.COMP-T257 +12 |
| MindAttic.Relay | M.RLY-T114 | story | Hub config | 680 | M.RLY-T112 |
| MindAttic.Relay | M.RLY-T115 | story | Spoke config | 680 | M.RLY-T112 |
| TownWalker | GGC-T91 | story | Hub between expeditions | 680 | GGC-T88, GGC-T89 |
| MindAttic.Tickets | M.TIX-T526 | story | db restore from dump | 590 | M.TIX-T385 |
| MindAttic.Relay | M.RLY-T128 | story | Ship Relay 2.0 | 560 | M.RLY-T126 |
| GridGame.Unity | GG-T2259 | task | Local folder renames | 480 | GG-T2258 |
| GridGame.Unity | GG-T1522 | task | Store screenshots refresh, both stores | 460 | GG-T2168, GG-T1524, GG-T1525, GG-T1526 +3 |
| GridGame.Unity | GG-T1534 | task | Review guidelines and Play policy audit | 460 | GG-T1543 |
| GridGame.Unity | GG-T2167 | task | Capture off unless the owner ticks GridGame in the Capture TaskIcon: t | 450 | M.CAPT-T254, M.CAPT-T255, M.CAPT-T256 |
| MindAttic.Relay | M.RLY-T154 | story | Tools write to the hub | 290 | M.RLY-T153 |
| Tutor | TUT-T262 | story | Phone layout | 290 | TUT-T296, TUT-T297 |
| Tutor | TUT-T263 | story | Keyboard-only learning flow | 290 | TUT-T296, TUT-T297 |
| Tutor | TUT-T264 | story | Friendly not-found page | 290 | TUT-T296, TUT-T297 |
| Tutor | TUT-T266 | story | Per-user theme without a flash | 280 | TUT-T296, TUT-T297 |
| Tutor | TUT-T267 | story | Per-user display name and avatar | 280 | TUT-T296, TUT-T297 |
| Tutor | TUT-T270 | story | Split the giant components | 190 | TUT-T296, TUT-T297 |
| Tutor | TUT-T271 | story | Retire legacy engine parts | 190 | TUT-T296, TUT-T297 |
| Tutor | TUT-T273 | story | Component tests for the learning flow | 180 | TUT-T296, TUT-T297 |
| Tutor | TUT-T274 | story | Browser tests on a seeded local site | 180 | TUT-T296, TUT-T297 |
| Tutor | TUT-T276 | story | LLM usage page | 170 | TUT-T296, TUT-T297 |
| Tutor | TUT-T277 | story | Faster pages | 170 | TUT-T296, TUT-T297 |
| Tutor | TUT-T299 | story | Fit and finish for 3.0 | 160 | TUT-T296, TUT-T297 |
| Tutor | TUT-T300 | story | Docs current and owner sign-off for 3.0 | 160 | TUT-T296, TUT-T297 |

### Wave 4

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2057 | task | Slice quest and bounty content | 1080 | GG-T1743, GG-T2055 |
| MindAttic.Relay | M.RLY-T47 | task | Relay CLI monitoring | 1070 | M.RLY-T41 |
| MindAttic.Vault | M.VALT-T211 | task | Flag keys outside Vault | 1070 | M.VALT-T210 |
| Unity.Cursory | UC-T39 | task | Enable Unity Relay join codes in Unity.Cursory (follow-up to UM-T71, l | 990 | UM-T104, UM-T105 |
| GridGame.Unity | GG-T2088 | task | Journal screens on the system | 980 | GG-T2055 |
| MindAttic.Relay | M.RLY-T44 | task | Orchestrator on Relay | 890 | M.RLY-T68 |
| Prose | PRS-T1219 | task | IxS contributions IxS unit 5 | 890 | PRS-T1218 |
| Hardware.ChiMesh | HCM-T19 | task | Record observed power budget | 880 | HCM-T18 |
| Unity.Rea.Ricochet | U.RICO-T22 | task | Join by code cannot work in the shipped build: the project is not link | 880 | U.RICO-T62, UM-T104, UM-T105 |
| Dissertation.ElenchusAtScale | DEAS-T21 | task | Review pass | 870 | DEAS-T17, DEAS-T19, DEAS-T20, DEAS-T43 |
| Formicarium | FOR-T55 | task | Install electronics and fluids | 870 | FOR-T52, FOR-T54 |
| Gadfly | GAD-T927 | story | Gradebook per objective | 790 | GAD-T664, GAD-T665, GAD-T666, GAD-T667 +25 |
| MindAttic.Authentication | M.AUTH-T109 | story | Startup filter checks order | 790 | M.AUTH-T4, M.AUTH-T5, M.AUTH-T11, M.AUTH-T6 +10 |
| MindAttic.Deploy | M.DPLY-T70 | story | Re-enable server app targets | 790 | M.DPLY-T12, MAT-T237 |
| Mods.MechWarrior5.SaveEditor | M5SE-T160 | story | Clans add-on packs | 790 | M5SE-T158, M5SE-T174 |
| ThinkTank | TT-T129 | story | Streamed participant replies | 790 | TT-T80, TT-T85, TT-T89, TT-T16 |
| Gadfly | GAD-T929 | story | Grade and appeal webhooks | 780 | GAD-T664, GAD-T665, GAD-T666, GAD-T667 +25 |
| MindAttic.Agency | MAT-T294 | task | Remove empty C:\Apps\MindAttic | 780 | GG-T1164, GGS-T36, IP-T654, M.LNCH-T146 +3 |
| MindAttic.Authentication | M.AUTH-T111 | story | Provision auth secrets | 780 | M.AUTH-T4, M.AUTH-T5, M.AUTH-T11, M.AUTH-T6 +10 |
| MindAttic.Export | M.EXPT-T75 | story | Export 8.0.0 released | 780 | M.EXPT-T73 |
| Unreal.Playground | UNR-T146 | task | Shipping performance baseline | 780 | UNR-T127, UNR-T115, UNR-T145 |
| Gadfly | GAD-T931 | story | Metered speech | 770 | GAD-T664, GAD-T665, GAD-T666, GAD-T667 +25 |
| IdiotProof | IP-T744 | task | MS-25 sign-off | 770 | IP-T634, IP-T635, IP-T641, IP-T645 +6 |
| MindAttic.Authentication | M.AUTH-T114 | story | Deterministic signed pack | 770 | M.AUTH-T4, M.AUTH-T5, M.AUTH-T11, M.AUTH-T6 +10 |
| ThinkTank | TT-T134 | story | Debate cost and progress | 770 | TT-T80, TT-T85, TT-T89, TT-T16 |
| Gadfly | GAD-T933 | story | Pilot feedback fixed | 760 | GAD-T664, GAD-T665, GAD-T666, GAD-T667 +25 |
| Gadfly | GAD-T935 | story | Owner signs off 1.1 | 750 | GAD-T664, GAD-T665, GAD-T666, GAD-T667 +25 |
| Gadfly | GAD-T962 | task | Docs for the conversational exam | 700 | GAD-T664, GAD-T665, GAD-T666, GAD-T667 +25 |
| MindAttic.Scheduler | M.SCHD-T125 | story | Remote target configured | 690 | M.SCHD-T90, M.SCHD-T91, MAT-T237, MAT-T459 |
| ThinkTank | TT-T137 | story | Closing verdict card | 690 | TT-T80, TT-T85, TT-T89, TT-T16 |
| ThinkTank | TT-T138 | story | Auto-vote every N rounds | 690 | TT-T80, TT-T85, TT-T89, TT-T16 |
| Dissertation.SyntheticExchangeTheory | SET-T100 | story | Submit to Philosophy & Technology | 680 | SET-T98 |
| MediaButler | MB-T127 | story | Live FileBot and OpenSubtitles harness | 680 | MB-T125, MB-T69 |
| ThinkTank | TT-T140 | story | Seat persona cards | 680 | TT-T80, TT-T85, TT-T89, TT-T16 |
| Dissertation.SyntheticExchangeTheory | SET-T102 | story | Submit the free-will paper | 670 | SET-T98 |
| MindAttic.Components | M.COMP-T268 | story | Web release tag | 670 | M.COMP-T264, M.COMP-T266, M.COMP-T255, M.COMP-T119 +14 |
| MindAttic.Relay | M.RLY-T117 | story | relay join and leave | 670 | M.RLY-T115 |
| SpaceGod.Unreal | US-T1014 | story | 1.1 sign-off | 670 | US-T1012, US-T1008, US-T1009, US-T1010 +7 |
| TownWalker | GGC-T93 | story | CC0 asset pass | 670 | GGC-T82, GGC-T83, GGC-T85, GGC-T88 +2 |
| TownWalker | GGC-T94 | story | Release and sign-off | 670 | GGC-T82, GGC-T83, GGC-T85, GGC-T88 +2 |
| Dissertation.SyntheticExchangeTheory | SET-T104 | story | Place the popular-science article | 660 | SET-T98 |
| TaxRateCollector | TRC-T189 | story | Shared SST scraper | 590 | TRC-T212 |
| ThinkTank | TT-T143 | story | Landing page and starters | 590 | TT-T80, TT-T85, TT-T89, TT-T16 |
| TaxRateCollector | TRC-T191 | story | Non-SST state rates | 580 | TRC-T212 |
| ThinkTank | TT-T145 | story | ThinkTank 2.0 release | 580 | TT-T80, TT-T85, TT-T89, TT-T16 |
| MindAttic.Tickets | M.TIX-T530 | story | Release 8.0 with sign-off | 570 | M.TIX-T526, M.TIX-T528, M.TIX-T532 |
| TaxRateCollector | TRC-T194 | story | USPS batch validation | 570 | TRC-T212 |
| MindAttic.Orchestrator | M.ORCH-T2523 | story | Events reach every app over Relay | 500 | M.RLY-T42, M.RLY-T67, M.RLY-T68 |
| MindAttic.Tickets | M.TIX-T534 | story | Desktop hears changes over Relay | 500 | M.RLY-T42, M.RLY-T67, M.RLY-T68 |
| MindAttic.Relay | M.RLY-T131 | story | Seam interfaces | 490 | M.RLY-T128 |
| TaxRateCollector | TRC-T197 | story | Wayback evidence capture | 490 | TRC-T212 |
| GridGame.Unity | GG-T2260 | task | Tickets registration moves | 480 | GG-T2259 |
| TaxRateCollector | TRC-T199 | story | PDF OCR cross-check | 480 | TRC-T212 |
| GridGame.Unity | GG-T1529 | task | OWNER: Play App content declarations | 460 | GG-T1526, GG-T1534, GG-T1541, GG-T1542 +3 |
| GridGame.Unity | GG-T1530 | task | OWNER: Enter Play store listing | 460 | GG-T1522, GG-T1526, GG-T1542, GG-T1524 +3 |
| GridGame.Unity | GG-T2107 | task | Harness slice flow | 440 | GG-T2063, GG-T2083 |

### Wave 5

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2064 | task | Slice balance by calculation | 1080 | GG-T2057, GG-T2063 |
| MindAttic.Vault | M.VALT-T212 | task | Dashboard docs | 1070 | M.VALT-T210, M.VALT-T211 |
| MindAttic.Agency | MAT-T358 | task | Agency follows the move | 980 | GG-T2259, GG-T2260 |
| MindAttic.Telemetry | M.TELE-T36 | task | Telemetry follows the move | 980 | GG-T2260 |
| Unity.Shared | MAU-T36 | task | Unity.Shared follows the move | 980 | GG-T2260 |
| Prose | PRS-T1220 | task | IxS contributions IxS unit 6 | 890 | PRS-T1219 |
| MindAttic.Relay | M.RLY-T45 | task | Tickets Desktop on Relay | 880 | M.RLY-T44 |
| Formicarium | FOR-T58 | task | Run empty for two weeks | 790 | FOR-T40, FOR-T55 |
| Hardware.ChiMesh | HCM-T33 | story | Build and provision two more nodes | 790 | HCM-T16, HCM-T19 |
| Dissertation.ElenchusAtScale | DEAS-T23 | task | Format and export | 780 | DEAS-T21, DEAS-T22, DT-T2 |
| MindAttic.Authentication | M.AUTH-T112 | story | Rotate the pepper | 780 | M.AUTH-T111, M.AUTH-T4, M.AUTH-T5, M.AUTH-T11 +11 |
| MindAttic.Media.Capture | M.CAPT-T250 | task | Media.Capture follows the move | 780 | GG-T2259, GG-T2260 |
| Mods.MechWarrior5.SaveEditor | M5SE-T208 | story | Docs for Clans mod support | 780 | M5SE-T160 |
| ThinkTank | TT-T131 | story | Debates survive refresh | 780 | TT-T129, TT-T80, TT-T85, TT-T89 +1 |
| MindAttic.Deploy | M.DPLY-T76 | story | Release Deploy 2.0 | 760 | M.DPLY-T70, M.DPLY-T72, M.DPLY-T74 |
| MindAttic.Orchestrator | M.ORCH-T2419 | task | Orchestrator follows the move | 760 | GG-T2260 |
| Gadfly | GAD-T938 | story | Signed-off legal set | 690 | GAD-T935 |
| IdiotProof | IP-T747 | story | Record actual fills | 690 | IP-T744 |
| MindAttic.Scheduler | M.SCHD-T126 | story | First full sync | 690 | M.SCHD-T125, M.SCHD-T90, M.SCHD-T91, MAT-T237 +1 |
| Gadfly | GAD-T940 | story | AI Act duties met | 680 | GAD-T935 |
| IdiotProof | IP-T749 | story | Track every order state | 680 | IP-T744 |
| IdiotProof | IP-T751 | story | Prove shorts against Alpaca | 670 | IP-T744 |
| MediaButler | MB-T129 | story | Release 6.0.0 | 670 | MB-T120, MB-T122, MB-T125, MB-T127 |
| Dissertation.SyntheticExchangeTheory | SET-T106 | story | Final polish and sign-off | 650 | SET-T100, SET-T102, SET-T104 |
| MindAttic.Scheduler | M.SCHD-T94 | task | Scheduler follows the move | 610 | GG-T2260 |
| TownWalker | GGC-T52 | task | TownWalker follows the move | 610 | GG-T2260 |
| Gadfly | GAD-T943 | story | Sign in with my institution | 590 | M.AUTH-T127, GAD-T935 |
| IdiotProof | IP-T754 | story | From-text emits canon | 590 | IP-T744 |
| MindAttic.Components | M.COMP-T271 | story | Games pin a tagged package | 590 | M.COMP-T264, M.COMP-T266, M.COMP-T268 |
| MindAttic.Components | M.COMP-T272 | story | EditMode coverage of controls | 590 | M.COMP-T264, M.COMP-T266, M.COMP-T268 |
| SpaceGod.Unreal | US-T1017 | story | Relic salvage and rare goods | 590 | US-T1014 |
| Unreal.Playground | UNR-T173 | story | Host from title | 590 | UNR-T146, UNR-T147, UNR-T148 |
| Gadfly | GAD-T945 | story | Self-serve upgrade | 580 | GAD-T935 |
| IdiotProof | IP-T756 | story | Drop web-only columns | 580 | IP-T744 |
| SpaceGod.Unreal | US-T1019 | story | Replaced fights kept | 580 | US-T1014 |
| TaxRateCollector | TRC-T192 | story | Home-rule local rates | 580 | TRC-T191, TRC-T212 |
| Gadfly | GAD-T947 | story | Audited accessibility | 570 | GAD-T935 |
| SpaceGod.Unreal | US-T994 | task | Manalith debris: continuous tail, not rock chunks (mirrors GG-T2190) | 570 | US-T1014 |
| SpaceGod.Unreal | US-T998 | task | Somnolith rename in spec | 570 | US-T1014 |
| MindAttic.Components | M.COMP-T290 | story | Games theme the shared controls | 500 | M.COMP-T264, M.COMP-T266, M.COMP-T268 |
| Gadfly | GAD-T950 | story | Published validity results | 490 | GAD-T935 |
| MindAttic.Relay | M.RLY-T132 | story | Local implementations | 490 | M.RLY-T131, M.RLY-T128 |
| ThinkTank | TT-T148 | story | UI on shared components | 490 | M.COMP-T264, M.COMP-T266, M.COMP-T268, TT-T145 |
| Gadfly | GAD-T952 | story | Published fairness results | 480 | GAD-T935 |
| GridGame.Unity | GG-T2262 | task | MindAttic.Docs follows the move | 480 | GG-T2260 |
| GridGame.Unity | GG-T2263 | task | Workspace root follows the move | 480 | GG-T2260 |
| ThinkTank | TT-T150 | story | Keyboard and phone ready | 480 | TT-T145 |
| Gadfly | GAD-T955 | story | Public launch signed off | 390 | GAD-T935 |
| ThinkTank | TT-T153 | story | Export, search, archive debates | 390 | TT-T145 |
| ThinkTank | TT-T155 | story | Every Legion provider seatable | 380 | TT-T145 |
| ThinkTank | TT-T157 | story | Smooth long debates | 370 | TT-T145 |
| ThinkTank | TT-T162 | story | Spend-free end-to-end tests | 280 | M.LEGN-T135, TT-T145 |
| ThinkTank | TT-T164 | story | ThinkTank 3.0 release | 270 | TT-T145 |

### Wave 6

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2052 | task | Battle and map use the icon set | 990 | GG-T1724, M.COMP-T290 |
| Unity.Shared | MAU-T31 | task | Consumer compile pass | 980 | MAU-T24, MAU-T36 |
| Prose | PRS-T1221 | task | IxS contributions IxS unit 7 | 890 | PRS-T1220 |
| MindAttic.Relay | M.RLY-T71 | task | Standard and tests | 870 | M.RLY-T45 |
| Formicarium | FOR-T59 | task | Review burn-in telemetry | 790 | FOR-T58 |
| Dissertation.ElenchusAtScale | DEAS-T24 | task | Submit manuscript | 780 | DEAS-T23 |
| Hardware.ChiMesh | HCM-T35 | story | Place nodes out of direct range | 780 | HCM-T33 |
| Mods.MechWarrior5.SaveEditor | M5SE-T209 | story | Release 8.0.0 | 780 | M5SE-T208 |
| Hardware.ChiMesh | HCM-T38 | story | Winter power verdict | 770 | HCM-T33 |
| MindAttic.Authentication | M.AUTH-T116 | story | Release 10.0 | 760 | M.AUTH-T109, M.AUTH-T112, M.AUTH-T114, M.AUTH-T111 +14 |
| MindAttic.Media.Capture | M.CAPT-T308 | story | App audio is the app's own | 690 | M.CAPT-T47, M.CAPT-T48, M.CAPT-T50, M.CAPT-T49 +15 |
| MindAttic.Scheduler | M.SCHD-T127 | story | Nightly sync enabled | 690 | M.SCHD-T126, M.SCHD-T90, M.SCHD-T91, MAT-T237 +1 |
| MindAttic.Vault | M.VALT-T216 | story | Desktop 1.0 released with sign-off | 690 | M.VALT-T126, M.VALT-T135, M.VALT-T13, M.VALT-T156 +15 |
| MindAttic.Media.Capture | M.CAPT-T311 | story | Stop reading old roots | 590 | M.CAPT-T47, M.CAPT-T48, M.CAPT-T50, M.CAPT-T49 +15 |
| Unreal.Playground | UNR-T174 | story | Join from title | 590 | UNR-T173, UNR-T146, UNR-T147, UNR-T148 |
| MindAttic.Components | M.COMP-T274 | story | Unity 1.1.0 release | 580 | M.COMP-T271, M.COMP-T272, M.COMP-T290, M.COMP-T264 +2 |
| IdiotProof | IP-T758 | story | 1.1 sign-off | 570 | IP-T747, IP-T749, IP-T751, IP-T754 +1 |
| SpaceGod.Unreal | US-T1022 | story | Finished-game sign-off | 560 | US-T1017, US-T1019, US-T994, US-T998 +1 |
| MindAttic.Relay | M.RLY-T133 | story | Hub settings | 490 | M.RLY-T132, M.RLY-T128 |
| GridGame.Unity | GG-T1546 | task | Wire consented crash reporting | 470 | GG-T1543, GG-T1545, M.TELE-T32, M.TELE-T34 +1 |
| TaxRateCollector | TRC-T209 | story | 2.0 release sign-off | 470 | TRC-T189, TRC-T191, TRC-T192, TRC-T194 +2 |
| ThinkTank | TT-T160 | story | Round loop under tests | 290 | TT-T131, TT-T145 |

### Wave 7

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| UnityRonin | U.RON-T33 | task | UnityRonin on R: | 990 | MAU-T24, MAU-T31, MAU-T36 |
| GridGame.Unity | GG-T2093 | task | World map HUD on the system | 980 | GG-T1731, GG-T2052, GG-T2053, GG-T2078 |
| GridGame.Unity | GG-T2094 | task | Label and icon audit tool | 980 | GG-T2052 |
| Unity.Cursory | UC-T73 | feature | Installed Windows players | 980 | MAU-T24, MAU-T31, MAU-T36 |
| Prose | PRS-T1222 | task | IxS contributions IxS unit 8 | 890 | PRS-T1221 |
| TownWalker | GGC-T41 | task | TownWalker on R: | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Rea.Chain | U.CHN-T124 | feature | Installed Windows players | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Rea.Hare | U.HARE-T142 | feature | Installed Windows players | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Rea.Incognito | U.INC-T67 | feature | Installed Windows players | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Rea.Overworld | U.OVW-T113 | feature | Installed Windows players | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Rea.ProjectVania | U.VAN-T50 | feature | Installed Windows players | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Rea.QuickDuel | UQD-T107 | feature | Installed Windows players | 890 | MAU-T24, MAU-T31, MAU-T36 |
| Unity.Shared | MAU-T32 | task | Cut release 2 | 890 | MAU-T24, MAU-T31 |
| MindAttic.Relay | M.RLY-T92 | task | Ship Relay 1.0 | 870 | M.RLY-T71 |
| Unity.Rea.Ricochet | U.RICO-T183 | feature | Installed Windows players | 790 | MAU-T24, MAU-T31, MAU-T36 |
| Formicarium | FOR-T61 | task | As-built design record and BOM | 780 | FOR-T59 |
| Hardware.ChiMesh | HCM-T36 | story | Record a multi-hop route | 780 | HCM-T35 |
| Mods.MechWarrior5.SaveEditor | M5SE-T210 | story | Modded Clans save signoff | 780 | M5SE-T209 |
| MindAttic.Authentication | M.AUTH-T119 | story | Register a passkey | 690 | M.AUTH-T109, M.AUTH-T111, M.AUTH-T112, M.AUTH-T114 +1 |
| MindAttic.Vault | M.VALT-T197 | story | Publish Vault to nuget.org | 690 | M.VALT-T216 |
| MindAttic.Media.Capture | M.CAPT-T312 | story | Drop the old agent name | 590 | M.CAPT-T311, M.CAPT-T47, M.CAPT-T48, M.CAPT-T50 +16 |
| Unreal.Playground | UNR-T176 | story | Combat replicates | 580 | UNR-T174, UNR-T146, UNR-T147, UNR-T148 |
| Unreal.Playground | UNR-T177 | story | Enemies fight everyone | 580 | UNR-T174, UNR-T146, UNR-T147, UNR-T148 |
| Unreal.Playground | UNR-T178 | story | Traversal replicates | 580 | UNR-T174, UNR-T146, UNR-T147, UNR-T148 |
| Unreal.Playground | UNR-T179 | story | Shared vehicles | 580 | UNR-T174, UNR-T146, UNR-T147, UNR-T148 |
| Unreal.Playground | UNR-T181 | story | Co-op respawn | 570 | UNR-T174, UNR-T146, UNR-T147, UNR-T148 |
| IdiotProof | IP-T761 | story | Offer Live on a go verdict | 490 | IP-T669, IP-T758 |
| IdiotProof | IP-T766 | story | Fill and close a paper option | 390 | IP-T758 |
| TaxRateCollector | TRC-T202 | story | Rates endpoint | 390 | TRC-T209 |
| IdiotProof | IP-T770 | story | Schema v2 option legs | 370 | IP-T758 |
| TaxRateCollector | TRC-T214 | story | Sign in with the shared auth | 285 | M.AUTH-T68, TRC-T209 |

### Wave 8

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2095 | task | Fix label findings on menus | 980 | GG-T2168, GG-T2086, GG-T2088, GG-T2094 |
| GridGame.Unity | GG-T2096 | task | Fix label findings in battle and map | 980 | GG-T2093, GG-T2094 |
| GridGame.Unity | GG-T2098 | task | Fit on every iPhone shape | 970 | GG-T2168, GG-T2086, GG-T2088, GG-T2093 |
| UnityRonin | U.RON-T45 | task | Owner phone playtest | 960 | U.RON-T33, U.RON-T42, U.RON-T43, U.RON-T44 |
| MindAttic.Legion | M.LEGN-T68 | task | Publish Legion 28 to nuget.org | 890 | M.LEGN-T20, M.VALT-T197 |
| Prose | PRS-T1223 | task | IxS contributions IxS unit 9 | 890 | PRS-T1222 |
| Unity.Rea.Chain | U.CHN-T127 | task | Owner plays Release | 880 | U.CHN-T126, U.CHN-T124 |
| Unity.Rea.Hare | U.HARE-T145 | task | Owner plays Release | 880 | U.HARE-T144, U.HARE-T142 |
| Unity.Rea.Incognito | U.INC-T70 | task | Owner plays Release | 880 | U.INC-T69, U.INC-T67 |
| Unity.Rea.Overworld | U.OVW-T116 | task | Owner plays Release | 880 | U.OVW-T115, U.OVW-T113 |
| Unity.Rea.ProjectVania | U.VAN-T53 | task | Owner plays Release | 880 | U.VAN-T52, U.VAN-T50 |
| Unity.Rea.QuickDuel | UQD-T110 | task | Owner plays Release | 880 | UQD-T109, UQD-T107 |
| MindAttic.Relay | M.RLY-T100 | story | Transactional outbox | 790 | M.RLY-T71, M.RLY-T92 |
| Unity.Rea.Ricochet | U.RICO-T186 | task | Owner plays Release | 770 | U.RICO-T165, U.RICO-T174, U.RICO-T166, U.RICO-T22 +1 |
| Hardware.ChiMesh | HCM-T40 | story | Release 1.1 sign-off | 760 | HCM-T36, HCM-T38 |
| Formicarium | FOR-T90 | story | Order and introduce the colony | 690 | FOR-T59, FOR-T61 |
| MindAttic.Authentication | M.AUTH-T120 | story | Sign in with a passkey | 690 | M.AUTH-T119, M.AUTH-T109, M.AUTH-T111, M.AUTH-T112 +2 |
| MindAttic.Authentication | M.AUTH-T121 | story | Manage passkeys | 690 | M.AUTH-T119, M.AUTH-T109, M.AUTH-T111, M.AUTH-T112 +2 |
| MindAttic.Vault | M.VALT-T199 | story | Package page and docs current | 680 | M.VALT-T197 |
| Unreal.Playground | UNR-T182 | story | Shared ending | 570 | UNR-T181, UNR-T146, UNR-T147, UNR-T148 |
| MindAttic.Media.Capture | M.CAPT-T315 | story | Ship Media.Capture 1.2 | 490 | M.CAPT-T308, M.CAPT-T312, M.CAPT-T311 |
| IdiotProof | IP-T763 | story | Short leg on paper | 480 | IP-T758, IP-T761 |
| IdiotProof | IP-T768 | story | Manual spreads | 380 | IP-T758, IP-T766 |
| TaxRateCollector | TRC-T204 | story | Rate-change webhooks | 380 | TRC-T202, TRC-T209 |
| IdiotProof | IP-T771 | story | Non-linear Risk Guardian | 370 | IP-T770 |
| TaxRateCollector | TRC-T207 | story | Manage subscription | 290 | TRC-T209, TRC-T214 |

### Wave 9

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2099 | task | Fit on every Galaxy shape | 970 | GG-T2098 |
| Prose | PRS-T1224 | task | IxS contributions IxS unit 10 | 890 | PRS-T1223 |
| MindAttic.Legion | M.LEGN-T116 | story | Runtime config resolver tests | 790 | M.LEGN-T68 |
| Unity.Rea.Hare | U.HARE-T238 | story | Every enemy number from data | 790 | U.HARE-T145 |
| Unity.Rea.Incognito | U.INC-T90 | story | Host and join on two machines | 790 | U.INC-T70, UM-T104, UM-T105 |
| Unity.Rea.Overworld | U.OVW-T137 | story | Host and join on two machines | 790 | U.OVW-T116, UM-T104, UM-T105 |
| Unity.Rea.ProjectVania | U.VAN-T72 | story | Host and join on two machines | 790 | U.VAN-T53, UM-T104, UM-T105 |
| Unity.Rea.QuickDuel | UQD-T126 | story | Host and join on two machines | 790 | UM-T104, UM-T105, UQD-T110 |
| UnityRonin | U.RON-T77 | story | Real Samurai and enemies | 790 | U.RON-T45 |
| MindAttic.Relay | M.RLY-T102 | story | Book published event | 780 | M.RLY-T100 |
| Formicarium | FOR-T91 | story | Thirty days without daily care | 690 | FOR-T90 |
| Hardware.ChiMesh | HCM-T43 | story | Lamp-style enclosure design | 690 | HCM-T40 |
| UnityRonin | U.RON-T83 | story | Rising difficulty | 690 | U.RON-T45 |
| UnityRonin | U.RON-T84 | story | Run result and restart | 690 | U.RON-T45 |
| MindAttic.Authentication | M.AUTH-T123 | story | Release 11.0 | 680 | M.AUTH-T120, M.AUTH-T121, M.AUTH-T119, M.AUTH-T127 +5 |
| Unity.Rea.Hare | U.HARE-T248 | story | Shared level session | 670 | U.HARE-T145, UM-T104, UM-T105 |
| Unreal.Playground | UNR-T184 | story | Two-player playthrough | 560 | UNR-T182, UNR-T176, UNR-T177, UNR-T178 +5 |
| IdiotProof | IP-T773 | story | 1.2 sign-off | 360 | IP-T761, IP-T763, IP-T766, IP-T768 +2 |
| TaxRateCollector | TRC-T211 | story | 3.0 release sign-off | 280 | TRC-T202, TRC-T204, TRC-T207, TRC-T214 |

### Wave 10

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2100 | task | Fit on the foldables | 970 | GG-T2099 |
| Prose | PRS-T1225 | task | IxS contributions IxS unit 11 | 890 | PRS-T1224 |
| Unity.Rea.Incognito | U.INC-T91 | story | Online keeps the original rules | 790 | U.INC-T90, U.INC-T70, UM-T104, UM-T105 |
| Unity.Rea.Overworld | U.OVW-T138 | story | Online keeps the original rules | 790 | U.OVW-T137, U.OVW-T116, UM-T104, UM-T105 |
| Unity.Rea.ProjectVania | U.VAN-T73 | story | Online keeps the original rules | 790 | U.VAN-T72, U.VAN-T53, UM-T104, UM-T105 |
| Unity.Rea.QuickDuel | UQD-T127 | story | Online keeps the original rules | 790 | UQD-T126, UM-T104, UM-T105, UQD-T110 |
| MindAttic.Relay | M.RLY-T103 | story | Prose refreshes on publish | 780 | M.RLY-T102 |
| UnityRonin | U.RON-T79 | story | Locomotion animation | 780 | U.RON-T77 |
| UnityRonin | U.RON-T80 | story | Duel animation set | 780 | U.RON-T77 |
| MindAttic.Legion | M.LEGN-T127 | story | Publish Legion 29 | 690 | M.LEGN-T116, M.LEGN-T117, M.LEGN-T118, M.LEGN-T120 +3 |
| Unity.Rea.Hare | U.HARE-T241 | story | Weapons online | 690 | U.HARE-T238, U.HARE-T248 |
| Unity.Rea.Hare | U.HARE-T242 | story | Health and respawn online | 690 | U.HARE-T248 |
| Hardware.ChiMesh | HCM-T45 | story | Rehouse a node | 680 | HCM-T43 |
| Formicarium | FOR-T94 | story | Three-phase experiment schedule | 590 | FOR-T91 |
| IdiotProof | IP-T776 | story | Generate when informed | 290 | IP-T773 |

### Wave 11

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Unity | GG-T2097 | task | Labels and icons sign-off | 980 | GG-T2095, GG-T2096, GG-T2100 |
| Prose | PRS-T1226 | task | IxS contributions IxS unit 12 | 890 | PRS-T1225 |
| Unity.Rea.Incognito | U.INC-T93 | story | Redeploy, docs current, sign-off | 780 | U.INC-T91, U.INC-T90 |
| Unity.Rea.Overworld | U.OVW-T140 | story | Redeploy, docs current, sign-off | 780 | U.OVW-T138, U.OVW-T137 |
| Unity.Rea.ProjectVania | U.VAN-T75 | story | Redeploy, docs current, sign-off | 780 | U.VAN-T73, U.VAN-T72 |
| Unity.Rea.QuickDuel | UQD-T129 | story | Redeploy, docs current, sign-off | 780 | UQD-T127, UQD-T126 |
| MindAttic.Legion | M.LEGN-T128 | story | Owner sign-off on 29 | 690 | M.LEGN-T127 |
| Unity.Rea.Hare | U.HARE-T244 | story | Rocks and structures online | 680 | U.HARE-T242 |
| UnityRonin | U.RON-T86 | story | Polish and sign-off | 680 | U.RON-T79, U.RON-T80, U.RON-T83, U.RON-T84 |
| Hardware.ChiMesh | HCM-T47 | story | Release 2.0 sign-off | 670 | HCM-T45 |
| Formicarium | FOR-T96 | story | Traffic by channel versus position | 580 | FOR-T94 |
| IdiotProof | IP-T778 | story | Reversion and fade templates | 280 | IP-T773, IP-T776 |
| IdiotProof | IP-T780 | story | Parameters from behaviour | 270 | IP-T773, IP-T776 |

### Wave 12

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| Prose | PRS-T1227 | task | IxS contributions IxS unit 13 | 890 | PRS-T1226 |
| MindAttic.Legion | M.LEGN-T138 | story | Generated media through Legion | 690 | M.LEGN-T126, M.LEGN-T127, M.LEGN-T128 |
| MindAttic.Legion | M.LEGN-T140 | story | Devices call Legion | 680 | M.LEGN-T126, M.LEGN-T127, M.LEGN-T128 |
| Unity.Rea.Hare | U.HARE-T245 | story | Enemies and boss online | 680 | U.HARE-T244 |
| Formicarium | FOR-T97 | story | Experiment write-up | 580 | FOR-T96 |
| GridGame.Unity | GG-T2108 | task | Acceptance run on iPhone 17 Pro | 440 | GG-T2064, GG-T2097, GG-T2100, GG-T2103 +2 |
| IdiotProof | IP-T782 | story | 2.0 sign-off | 260 | IP-T776, IP-T778, IP-T780 |

### Wave 13

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| Prose | PRS-T1410 | task | Speech and video through Legion | 970 | M.LEGN-T138 |
| Hardware.Claudia | HC-T14 | task | Converse from boot | 890 | HC-T13, M.LEGN-T140 |
| Prose | PRS-T1228 | task | IxS contributions IxS unit 14 | 890 | PRS-T1227 |
| Unity.Rea.Hare | U.HARE-T246 | story | Drops and helpers online | 680 | U.HARE-T245 |
| MindAttic.Legion | M.LEGN-T142 | story | Legion 30 released | 670 | M.LEGN-T138, M.LEGN-T140 |
| Formicarium | FOR-T99 | story | Release 1.1 sign-off | 570 | FOR-T97 |
| GridGame.Unity | GG-T2109 | task | Acceptance run on Galaxy S25 | 440 | GG-T2108 |

### Wave 14

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| Hardware.Claudia | HC-T16 | task | Mark hardware row verified | 880 | HC-T14 |
| Prose | PRS-T1085 | task | Read and fix books 1-8 | 690 | PRS-T911, PRS-T1137, PRS-T1138, PRS-T1139 +48 |
| Prose | PRS-T1086 | task | Read and fix books 9-16 | 690 | PRS-T911, PRS-T1137, PRS-T1138, PRS-T1139 +48 |
| Prose | PRS-T1087 | task | Read and fix books 17-23 | 690 | PRS-T911, PRS-T1137, PRS-T1138, PRS-T1139 +48 |
| Unity.Rea.Hare | U.HARE-T249 | story | Server and bots play a level | 670 | U.HARE-T246, U.HARE-T248, U.HARE-T145, UM-T104 +1 |
| Formicarium | FOR-T102 | story | Expansion chamber design | 490 | FOR-T99 |
| GridGame.Unity | GG-T2110 | task | OWNER: play the slice | 440 | GG-T2068, GG-T2105, GG-T2109 |

### Wave 15

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| Hardware.Claudia | HC-T17 | task | Add claudia_vault.py to BIBLE | 880 | HC-T16 |
| Hardware.Claudia | HC-T32 | story | Verify the array microphone | 790 | HC-T16 |
| Hardware.Claudia | HC-T34 | story | Verify OpenAI speech | 780 | HC-T16, M.LEGN-T140 |
| Hardware.Claudia | HC-T35 | story | Verify ElevenLabs voice | 780 | HC-T16, M.LEGN-T140 |
| Hardware.Claudia | HC-T38 | story | Verify the battery build | 690 | HC-T16 |
| Prose | PRS-T1287 | task | Full wiki sync from local Hub | 680 | PRS-T1085, PRS-T1086, PRS-T1087 |
| Hardware.Claudia | HC-T44 | story | Voice control of a smart plug | 670 | HC-T16 |
| Unity.Rea.Hare | U.HARE-T251 | story | Docs and players current | 660 | U.HARE-T249, U.HARE-T238, U.HARE-T241, U.HARE-T242 +3 |
| Formicarium | FOR-T104 | story | Build and connect the chamber | 480 | FOR-T102 |
| GridGame.Unity | GG-T1714 | story | Moors battles batch 2 | 380 | GG-T1713, GG-T2107, GG-T2108, GG-T2109 +1 |
| GridGame.Unity | GG-T2277 | story | New regions get battles | 380 | GG-T2107, GG-T2108, GG-T2109, GG-T2110 |
| GridGame.Unity | GG-T1755 | task | Quest objective kinds | 370 | GG-T2107, GG-T2108, GG-T2109, GG-T2110 |
| GridGame.Unity | GG-T2279 | story | Ship 1.1 on Google Play | 360 | GG-T2107, GG-T2108, GG-T2109, GG-T2110 |

### Wave 16

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| Prose | PRS-T792 | task | Owner signoff: read the pressed Season 1 books on the GLMZ wiki and de | 690 | PRS-T1287, PRS-T1085, PRS-T1086, PRS-T1087 |
| Hardware.Claudia | HC-T40 | story | Verify a printed case | 680 | HC-T38 |
| Unity.Rea.Hare | U.HARE-T252 | story | Owner plays online | 660 | U.HARE-T251, U.HARE-T238, U.HARE-T241, U.HARE-T242 +3 |
| Formicarium | FOR-T105 | story | Chamber monitoring | 480 | FOR-T104 |
| GridGame.Unity | GG-T1756 | task | Wild hero event | 370 | GG-T1755, GG-T2107, GG-T2108, GG-T2109 +1 |
| GridGame.Unity | GG-T1532 | task | iOS privacy manifest and export compliance | 290 | GG-T2279 |
| GridGame.Unity | GG-T1533 | task | iOS icon set and launch screen | 290 | GG-T2279 |
| GridGame.Unity | GG-T1535 | task | OWNER: Apple Developer Program | 290 | GG-T2279 |
| GridGame.Unity | GG-T1115 | story | Play Games Console setup | 280 | GG-T1526, GG-T2279 |
| GridGame.Unity | GG-T2282 | story | Ship 1.2 on both stores | 270 | GG-T2279 |

### Wave 17

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T35 | task | Submit The Cabal | 990 | PRS-T792 |
| KdpPublish | KP-T49 | task | List Read the Room | 990 | PRS-T792 |
| KdpPublish | KP-T50 | task | List Babineaux Guide | 990 | PRS-T792 |
| Hardware.Claudia | HC-T43 | story | Release 1.1 sign-off | 660 | HC-T32, HC-T34, HC-T35, HC-T40 +1 |
| GridGame.Unity | GG-T1510 | task | Final store readiness re-audit | 490 | GG-T1522, GG-T1532, GG-T1533, GG-T1534 +3 |
| Prose | PRS-T1375 | story | Schism passages | 490 | PRS-T792 |
| Prose | PRS-T1376 | story | Bestiary overhaul | 490 | PRS-T792 |
| Prose | PRS-T1377 | story | KTFOW background woven in | 490 | PRS-T792 |
| Prose | PRS-T1379 | story | Terminology sweeps | 480 | PRS-T792 |
| Prose | PRS-T1380 | story | Book-report pass | 480 | PRS-T792 |
| Formicarium | FOR-T107 | story | Release 2.0 sign-off | 470 | FOR-T105 |
| Prose | PRS-T1382 | story | Collections through the factory | 470 | PRS-T792 |
| Prose | PRS-T1390 | story | Requested game-text kinds | 390 | PRS-T792 |
| GridGame.Unity | GG-T1757 | task | Remove wits quiz | 370 | GG-T1756, GG-T2107, GG-T2108, GG-T2109 +1 |
| GridGame.Unity | GG-T1536 | task | OWNER: Paid Apps agreement, tax, banking | 290 | GG-T1535, GG-T2279 |
| GridGame.Unity | GG-T1537 | task | OWNER: App ID and App Store Connect record | 290 | GG-T1535, GG-T2279 |
| GridGame.Unity | GG-T479 | task | iOS build pipeline | 290 | GG-T1535, GG-T2279 |
| GridGame.Unity | GG-T1116 | story | Install Play Games plugin | 280 | GG-T1115, GG-T2279 |
| GridGame.Unity | GG-T1310 | story | Duo support engine | 190 | GG-T2282 |
| GridGame.Unity | GG-T1461 | task | Commander advice card | 180 | GG-T2282 |
| GridGame.Unity | GG-T1465 | task | Orders in Core | 180 | GG-T2282 |
| GridGame.Unity | GG-T2285 | story | Enchanting in the game | 170 | GG-T2282 |
| GridGame.Unity | GG-T1458 | task | Cosmetics on screen and wardrobe | 160 | GG-T2282 |
| GridGame.Unity | GG-T1462 | task | Season pass rules | 160 | GG-T2282 |
| GridGame.Unity | GG-T2287 | story | Ship the finished game | 150 | GG-T2282 |

### Wave 18

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T51 | task | Record Series 1 ASINs | 990 | KP-T35, KP-T49, KP-T50, PRS-T792 |
| GridGame.Studio | GGS-T60 | story | Edit hero side-story chains | 790 | GG-T1755, GG-T1756, GG-T1757 |
| GridGame.Unity | GG-T1520 | task | OWNER: publish Commander texts | 790 | GG-T1461 |
| GridGame.Unity | GG-T1531 | task | OWNER: Play production rollout | 460 | GG-T1510, GG-T1527, GG-T1529, GG-T1530 +2 |
| Prose | PRS-T1400 | story | Prose 2.0 docs current | 380 | PRS-T1375, PRS-T1376, PRS-T1377, PRS-T1379 +4 |
| Prose | PRS-T1401 | story | Owner sign-off 2.0 | 380 | PRS-T1375, PRS-T1376, PRS-T1377, PRS-T1379 +4 |
| GridGame.Unity | GG-T1759 | task | Holds side stories | 370 | GG-T1755, GG-T1756, GG-T1757, GG-T2107 +3 |
| GridGame.Unity | GG-T1538 | task | OWNER: TestFlight build and sandbox purchase | 290 | GG-T1532, GG-T1533, GG-T1536, GG-T1537 +2 |
| GridGame.Unity | GG-T1117 | story | Cloud save phone check | 280 | GG-T1116, GG-T2279 |
| GridGame.Unity | GG-T1127 | story | iCloud App ID setup | 280 | GG-T1537, GG-T2279 |
| GridGame.Unity | GG-T1311 | story | Duo supports for the core cast | 190 | GG-T1310, GG-T2282 |
| GridGame.Unity | GG-T1466 | task | Orders HUD and playback | 180 | GG-T1461, GG-T1465, GG-T2282 |
| GridGame.Unity | GG-T1467 | task | Bots issue orders | 180 | GG-T1465, GG-T2282 |
| GridGame.Unity | GG-T1463 | task | Season pass screen | 160 | GG-T1462, GG-T2282 |

### Wave 19

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T36 | task | Link wiki listings | 980 | KP-T35, KP-T51, KP-T49, KP-T50 +1 |
| GridGame.Studio | GGS-T68 | story | Edit enchanting and cosmetics | 690 | GG-T1458, GG-T1462, GG-T1463, GG-T2285 |
| GridGame.Unity | GG-T1570 | task | Run the RC stability check | 450 | GG-T1291, GG-T1381, GG-T1333, GG-T1334 +23 |
| GridGame.Unity | GG-T1760 | task | Street side stories | 370 | GG-T1759, GG-T1755, GG-T1756, GG-T1757 +4 |
| GridGame.Unity | GG-T1539 | task | OWNER: App Store submission | 290 | GG-T1510, GG-T1522, GG-T1534, GG-T1538 +4 |
| Prose | PRS-T1385 | story | SCRY campaign | 290 | PRS-T1401 |
| Prose | PRS-T1386 | story | GOSPEL campaign | 290 | PRS-T1401 |
| Prose | PRS-T1387 | story | NONFICTION campaign | 290 | PRS-T1401 |
| GridGame.Unity | GG-T1128 | story | iCloud Xcode build check | 280 | GG-T1127, GG-T2279 |
| Prose | PRS-T1392 | story | Sync a second universe wiki | 190 | PRS-T1401 |
| Prose | PRS-T1393 | story | Clear the reconciliation backlog | 190 | PRS-T1401 |
| GridGame.Unity | GG-T1468 | task | Order tests written | 180 | GG-T1465, GG-T1467, GG-T2282 |
| Prose | PRS-T1397 | story | Export folder layout | 180 | PRS-T1401 |
| Prose | PRS-T1398 | story | Exports on the web | 180 | PRS-T1401 |

### Wave 20

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T73 | story | List later GLMZ books | 790 | PRS-T1375, PRS-T1376, PRS-T1377, PRS-T1379 +7 |
| KdpPublish | KP-T84 | story | Each new listing is announced | 700 | M.RLY-T100, KP-T35, KP-T49, KP-T50 +2 |
| GridGame.Studio | GGS-T67 | story | Edit Commander advice and orders | 690 | GG-T1461, GG-T1465, GG-T1466, GG-T1467 +1 |
| GridGame.Unity | GG-T596 | task | Tune and record | 450 | GG-T1570 |
| GridGame.Unity | GG-T1761 | task | Lantern side stories | 370 | GG-T1760, GG-T1755, GG-T1756, GG-T1757 +4 |
| GridGame.Unity | GG-T1129 | story | iCloud save phone check | 280 | GG-T1128, GG-T2279 |
| Prose | PRS-T1396 | story | Quiet Hub | 170 | PRS-T1385, PRS-T1386, PRS-T1387, PRS-T1392 +4 |
| Prose | PRS-T1403 | story | Prose 3.0 docs current | 170 | PRS-T1385, PRS-T1386, PRS-T1387, PRS-T1392 +4 |
| Prose | PRS-T1404 | story | Owner sign-off 3.0 | 170 | PRS-T1385, PRS-T1386, PRS-T1387, PRS-T1392 +4 |

### Wave 21

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T74 | story | Wiki links for later seasons | 790 | KP-T73, PRS-T1375, PRS-T1376, PRS-T1377 +8 |
| KdpPublish | KP-T76 | story | Per-universe listings | 780 | KP-T73, PRS-T1385, PRS-T1386, PRS-T1387 +5 |
| GridGame.Unity | GG-T1762 | task | Fendark Wild Ember side stories | 370 | GG-T1761, GG-T1755, GG-T1756, GG-T1757 +4 |

### Wave 22

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T77 | story | Universe ASINs recorded | 780 | KP-T76, PRS-T1385, PRS-T1386, PRS-T1387 +5 |
| GridGame.Unity | GG-T1765 | task | Swamp region | 390 | GG-T1755, GG-T1756, GG-T1757, GG-T1759 +7 |

### Wave 23

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T80 | story | Launch-mode parsing tests | 690 | KP-T73, KP-T74, KP-T76, KP-T77 +5 |
| KdpPublish | KP-T81 | story | Run-log formatting tests | 690 | KP-T73, KP-T74, KP-T76, KP-T77 +5 |
| GridGame.Unity | GG-T1766 | task | Mountains region | 390 | GG-T1765, GG-T1755, GG-T1756, GG-T1757 +8 |

### Wave 24

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| KdpPublish | KP-T82 | story | 2.0 docs and owner sign-off | 690 | KP-T80, KP-T81, KP-T73, KP-T74 +7 |
| GridGame.Unity | GG-T1768 | task | Remaining regions plan | 390 | GG-T1765, GG-T1766, GG-T1755, GG-T1756 +9 |

### Wave 25

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Studio | GGS-T59 | story | Edit new regions and their battles | 790 | GG-T1765, GG-T1766, GG-T1768, GG-T2277 +1 |
| GridGame.Studio | GGS-T61 | story | Region paintings by paste | 790 | GG-T1768 |

### Wave 26

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Studio | GGS-T63 | story | Owner signs off Studio 1.1 | 780 | GGS-T59, GGS-T60, GGS-T61 |

### Wave 27

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Studio | GGS-T66 | story | Edit Duo supports | 690 | GG-T1310, GGS-T63 |

### Wave 28

| Repo | Ticket | Level | Name | Priority | Waits for |
|---|---|---|---|---|---|
| GridGame.Studio | GGS-T70 | story | Owner signs off the finished Studio | 680 | GGS-T66, GGS-T67, GGS-T68 |

## Part 2: the river (each repo's tree, top down, with each leaf's wave)

### AssetForge

- **epic** AF-T17 Every project art through one pipeline
  - **feature** AF-T18 Installed where every project can call it
    - **task** AF-T19 assetforge on R: - wave 0
  - **feature** AF-T25 One clean-up and crop step for every project
    - **story** AF-T26 Clean up and crop images - wave 0
  - **feature** AF-T20 Safe to distribute
    - **task** AF-T21 Licence-clean dependencies - wave 0
  - **feature** AF-T22 Polish and release 1.0
    - **task** AF-T23 Docs current - wave 1
    - **task** AF-T24 Owner sign-off: real art - wave 2
  - **feature** AF-T27 Mesh normalisation for every engine
    - **story** AF-T28 Normalise meshes for any engine - wave 0
  - **?** AF-T29 MS-164 check #2 (exists) fails: assetforge installed at R:\MindAttic\A - wave 0

### Auto.WebNav

- **epic** AWN2-T4 Polish and release 5.0
  - **feature** AWN2-T6 Documentation describes 5.0
    - **task** AWN2-T10 README to 5.0.0 - wave 0
  - **feature** AWN2-T7 Release tag
    - **task** AWN2-T11 Tag v5.0.0 - wave 1
- **epic** AWN2-T5 Consumer alignment
  - **feature** AWN2-T8 Consumers can upgrade
    - **task** AWN2-T12 Write UPGRADING.md - wave 0
  - **feature** AWN2-T9 Consumers see their version
    - **task** AWN2-T13 Consumer version script - wave 0

### Automata

- **epic** AUT-T53 Ship-ready engine
  - **feature** AUT-T55 Every demo checks out
    - **task** AUT-T60 Fix verify-demos failures - wave 0
  - **feature** AUT-T56 Scheduler hand-off
    - **task** AUT-T20 Stop registering the MindAttic.Automata.Tick scheduled task (SchTasksR - wave 0
  - **feature** AUT-T57 Datasets can be removed
    - **task** AUT-T61 Delete a dataset - wave 0
  - **feature** AUT-T95 Deploy on R:
    - **task** AUT-T51 Automata C: cleanup - wave 0
- **epic** AUT-T54 Polish and release 3.0
  - **feature** AUT-T58 Documentation describes 3.0
    - **task** AUT-T17 Bring docs/overview.md up to date for Automata 3.0 (what it is, setup, - wave 0
  - **feature** AUT-T59 Release tag
    - **task** AUT-T62 Tag v3.0.0 - wave 1

### Corobs

- **epic** COR-T55 Full-matrix verification
  - **feature** COR-T58 Conformance vectors current
    - **task** COR-T61 Regenerate and diff vectors - wave 0
  - **feature** COR-T57 Every port builds and passes
    - **task** COR-T62 Run full matrix and fix failures - wave 1
- **epic** COR-T56 Polish and release 1.0
  - **feature** COR-T59 Version 1.0.0 everywhere
    - **task** COR-T63 Bump all manifests to 1.0.0 - wave 2
  - **feature** COR-T60 Release tag
    - **task** COR-T64 Tag v1.0.0 - wave 3

### Dissertation.ElenchusAtScale

- **epic** DEAS-T3 The argument complete
  - **feature** DEAS-T6 Empirical test chapter
    - **task** DEAS-T14 Draft Chapter 7 design - wave 0
    - **task** DEAS-T15 Draft Chapter 7 decisions - wave 1
  - **feature** DEAS-T7 Conclusion
    - **task** DEAS-T16 Draft Chapter 8 - wave 2
  - **feature** DEAS-T8 Abstract and front matter
    - **task** DEAS-T17 Final abstract - wave 3
  - **feature** DEAS-T42 Elenchus as conversation
    - **task** DEAS-T43 Revise ch.2-6 for dialogue - wave 1
- **epic** DEAS-T4 Every claim verified
  - **feature** DEAS-T9 Research notes published
    - **task** DEAS-T18 Bring research notes over - wave 0
  - **feature** DEAS-T10 Every source verified
    - **task** DEAS-T19 Measurement theory sources - wave 0
    - **task** DEAS-T20 Close remaining ledger items - wave 1
  - **feature** DEAS-T11 Whole-manuscript review
    - **task** DEAS-T21 Review pass - wave 4
- **epic** DEAS-T5 Manuscript submitted
  - **feature** DEAS-T12 Submission target
    - **task** DEAS-T22 Choose program and rules - wave 0
  - **feature** DEAS-T13 Formatted submission
    - **task** DEAS-T23 Format and export - wave 5
    - **task** DEAS-T24 Submit manuscript - wave 6

### Dissertation.NestedHierarchyAbstraction

- **epic** DNHA-T6 Submitted manuscript
  - **feature** DNHA-T16 Polish and release
    - **story** DNHA-T29 Owner sign-off - wave 0

### Dissertation.SyntheticExchangeTheory

- **epic** SET-T67 Submission decided
  - **feature** SET-T70 Venue and requirements
    - **task** SET-T107 Owner reviews text decisions - wave 0
    - **task** SET-T75 Choose program and rules - wave 0
  - **feature** SET-T71 License and acknowledgements
    - **task** SET-T76 Choose and add license - wave 0
    - **task** SET-T77 Earlier ethics paper - wave 0
- **epic** SET-T68 Every claim verified
  - **feature** SET-T72 Every source verified
    - **task** SET-T78 Close Appendix D items - wave 0
  - **feature** SET-T73 Figures in exports
    - **task** SET-T79 Re-export with figures - wave 0
- **epic** SET-T69 Manuscript submitted
  - **feature** SET-T74 Formatted submission
    - **task** SET-T80 Format and export - wave 1
    - **task** SET-T81 Submit manuscript - wave 2
- **epic** SET-T96 Companion papers placed
  - **feature** SET-T97 Agreement with the dissertation
    - **story** SET-T98 Re-align companion papers - wave 3
  - **feature** SET-T99 Philosophy & Technology submission
    - **story** SET-T100 Submit to Philosophy & Technology - wave 4
  - **feature** SET-T101 Free-will paper submission
    - **story** SET-T102 Submit the free-will paper - wave 4
  - **feature** SET-T103 Popular-science placement
    - **story** SET-T104 Place the popular-science article - wave 4
  - **feature** SET-T105 Polish and release
    - **story** SET-T106 Final polish and sign-off - wave 5

### Dissertation.Tools

- **epic** DT-T4 Publish pipeline
  - **feature** DT-T6 Article links its downloads
    - **task** DT-T2 Pages download line - wave 0
- **epic** DT-T5 Polish and release 1.0
  - **feature** DT-T7 Documentation names what exists
    - **task** DT-T9 Fix stale names in docs - wave 1
  - **feature** DT-T8 1.0 tag
    - **task** DT-T10 CHANGELOG and v1.0.0 - wave 2
  - **feature** DT-T23 One Dissertations repo
    - **task** DT-T24 Subtree-merge the dissertations - wave 0

### Formicarium

- **epic** FOR-T42 Dashboard ready for hardware
  - **feature** FOR-T43 Runs from the standard install
    - **task** FOR-T40 Formicarium on R: - wave 1
    - **task** FOR-T44 Default DB to local SQL - wave 0
  - **feature** FOR-T45 Firmware fault contract
    - **task** FOR-T7 NUnit tests for dashboard Models/DeviceState.cs helpers and firmware c - wave 0
- **epic** FOR-T46 A working column
  - **feature** FOR-T47 Parts sourced
    - **task** FOR-T48 Refresh BOM prices and links - wave 0
    - **task** FOR-T49 Order parts and nest core - wave 1
  - **feature** FOR-T50 Subsystems proven on the bench
    - **task** FOR-T51 Flash firmware to ESP32 - wave 2
    - **task** FOR-T52 Bench bring-up of subsystems - wave 3
  - **feature** FOR-T53 Column assembled
    - **task** FOR-T54 Cut and weld the column - wave 2
    - **task** FOR-T55 Install electronics and fluids - wave 4
- **epic** FOR-T56 A proven, documented column
  - **feature** FOR-T57 Two-week empty run
    - **task** FOR-T58 Run empty for two weeks - wave 5
    - **task** FOR-T59 Review burn-in telemetry - wave 6
  - **feature** FOR-T60 As-built documentation
    - **task** FOR-T61 As-built design record and BOM - wave 7
- **epic** FOR-T88 Colony in residence
  - **feature** FOR-T89 Colony established
    - **story** FOR-T90 Order and introduce the colony - wave 8
    - **story** FOR-T91 Thirty days without daily care - wave 9
- **epic** FOR-T92 Colour experiment
  - **feature** FOR-T93 Colour preference measured
    - **story** FOR-T94 Three-phase experiment schedule - wave 10
  - **feature** FOR-T95 Result analysed and written up
    - **story** FOR-T96 Traffic by channel versus position - wave 11
    - **story** FOR-T97 Experiment write-up - wave 12
  - **feature** FOR-T98 Polish and release 1.1
    - **story** FOR-T99 Release 1.1 sign-off - wave 13
- **epic** FOR-T100 Expansion chamber
  - **feature** FOR-T101 Expansion design
    - **story** FOR-T102 Expansion chamber design - wave 14
  - **feature** FOR-T103 Expansion build
    - **story** FOR-T104 Build and connect the chamber - wave 15
    - **story** FOR-T105 Chamber monitoring - wave 16
  - **feature** FOR-T106 Polish and release 2.0
    - **story** FOR-T107 Release 2.0 sign-off - wave 17

### Gadfly

- **epic** GAD-T829 Proven with a real instructor
  - **feature** GAD-T66 Pilot with Erin
    - **task** GAD-T664 Pilot demo org - wave 0
    - **task** GAD-T665 Pilot course from Erin's source material - wave 1
    - **task** GAD-T666 Pilot: five real voice sessions - wave 2
    - **task** GAD-T667 Pilot: review sessions and file Erin's feedback tickets - wave 3
  - **feature** GAD-T830 Grading quality evidence
    - **task** GAD-T614 Spanish tester validation - wave 0
    - **task** GAD-T670 Re-read fast-model agreement - wave 0
  - **feature** GAD-T884 Live host verified
    - **task** GAD-T868 Live host verified - wave 0
  - **feature** GAD-T976 Main suite stays green
    - **?** GAD-T969 Fails on main: Gadfly.Tests.Engine.QuestionStreamingTests.AReplyRunnin - wave 0
    - **?** GAD-T970 Fails on main: Gadfly.Tests.Engine.OneQuestionPerTurnTests.AFirstQuest - wave 0
    - **?** GAD-T971 Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.LeavesRoomForU - wave 0
    - **?** GAD-T972 Fails on main: Gadfly.Tests.Engine.OneQuestionPerTurnTests.AnOverlongD - wave 0
    - **?** GAD-T973 Fails on main: Gadfly.Tests.Engine.ExamPromptsTests.Question_ForbidsRe - wave 0
    - **?** GAD-T974 Fails on main: Gadfly.Tests.Server.Scenarios.MasterPlanScenarioTests.S - wave 0
    - **?** GAD-T993 Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.Retention_Re - wave 0
    - **?** GAD-T994 Fails on main: Gadfly.Tests.Server.StaleSessionSweepTests.AbandonedSes - wave 0
    - **?** GAD-T995 Fails on main: Gadfly.Tests.Engine.PlannerSimulationTests.ScenarioH_Li - wave 0
    - **?** GAD-T996 Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TurnLimit_Ends - wave 0
    - **?** GAD-T997 Fails on main: Gadfly.Tests.Server.Scenarios.MasterPlanScenarioTests.S - wave 0
    - **?** GAD-T998 Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TimeMultiplier - wave 0
    - **?** GAD-T999 Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.Skipping_OrA - wave 0
    - **?** GAD-T1000 Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TimeIsCheckedB - wave 0
    - **?** GAD-T1001 Fails on main: Gadfly.Tests.Server.SessionOrchestratorTests.AnsweringP - wave 0
    - **?** GAD-T1002 Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.NoSynthesis_Wh - wave 0
    - **?** GAD-T1003 Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.SkipReflecti - wave 0
    - **?** GAD-T1004 Fails on main: Gadfly.Tests.Engine.QuestionPlannerTests.TimeUp_EndsThe - wave 0
    - **?** GAD-T1005 Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.Answering_St - wave 0
    - **?** GAD-T1006 Fails on main: Gadfly.Tests.Server.LiveSessionTests.TimeUpFromAnOldCou - wave 0
    - **?** GAD-T1007 Fails on main: Gadfly.Tests.Server.ClosingReflectionTests.AfterTheLast - wave 0
    - **?** GAD-T1008 Fails on main: Gadfly.Tests.Server.Scenarios.MasterPlanScenarioTests.S - wave 0
- **epic** GAD-T925 Complete for the pilot's school
  - **feature** GAD-T926 Per-objective LMS grades
    - **story** GAD-T927 Gradebook per objective - wave 4
  - **feature** GAD-T928 More webhook events
    - **story** GAD-T929 Grade and appeal webhooks - wave 4
  - **feature** GAD-T930 Speech cost metering
    - **story** GAD-T931 Metered speech - wave 4
  - **feature** GAD-T932 Pilot feedback worked
    - **story** GAD-T933 Pilot feedback fixed - wave 4
  - **feature** GAD-T934 Polish and release 1.1
    - **story** GAD-T935 Owner signs off 1.1 - wave 4
  - **feature** GAD-T956 Conversational elenchus
    - **task** GAD-T962 Docs for the conversational exam - wave 4
- **epic** GAD-T936 Contracts and compliance
  - **feature** GAD-T937 Customer legal documents
    - **story** GAD-T938 Signed-off legal set - wave 5
  - **feature** GAD-T939 AI Act duties
    - **story** GAD-T940 AI Act duties met - wave 5
- **epic** GAD-T941 Institution-ready platform
  - **feature** GAD-T942 Institutional sign-in
    - **story** GAD-T943 Sign in with my institution - wave 5
  - **feature** GAD-T944 Payments live
    - **story** GAD-T945 Self-serve upgrade - wave 5
  - **feature** GAD-T946 Accessibility audit
    - **story** GAD-T947 Audited accessibility - wave 5
- **epic** GAD-T948 Validation evidence
  - **feature** GAD-T949 Validity study
    - **story** GAD-T950 Published validity results - wave 5
  - **feature** GAD-T951 Fairness results
    - **story** GAD-T952 Published fairness results - wave 5
  - **feature** GAD-T954 Polish and release 2.0
    - **story** GAD-T955 Public launch signed off - wave 5

### GridGame.Studio

- **epic** GGS-T37 Installed like every app
  - **feature** GGS-T39 Run menu deploy
    - **task** GGS-T35 GridGame.Studio on run menu - wave 1
    - **task** GGS-T36 GridGame.Studio C: cleanup - wave 2
  - **feature** GGS-T40 Docs follow the deploy
    - **task** GGS-T43 Docs name the R: deploy - wave 2
- **epic** GGS-T38 Parity with GridGame 1.0
  - **feature** GGS-T41 Schema follows the game
    - **task** GGS-T44 Regenerate schema for 1.0 content - wave 0
  - **feature** GGS-T42 Rules follow the game
    - **task** GGS-T45 Mirror 1.0 content rules - wave 0
  - **feature** GGS-T54 Follows the Convergence move
    - **task** GGS-T47 tools/lesson_images.py OUT and tools/game_repo.py RES_REL still point  - wave 0
    - **task** GGS-T48 Rename inside GridGame.Studio - wave 1
  - **feature** GGS-T55 Studio 1.0 polish and sign-off
    - **task** GGS-T56 Owner signs off Studio 1.0 - wave 3
  - **feature** GGS-T71 Art through the shared pipeline
    - **story** GGS-T72 Uses AssetForge's clean-up and crop - wave 1
- **epic** GGS-T57 Whole-world content parity
  - **feature** GGS-T58 Regions, battles and side stories
    - **story** GGS-T59 Edit new regions and their battles - wave 25
    - **story** GGS-T60 Edit hero side-story chains - wave 18
    - **story** GGS-T61 Region paintings by paste - wave 25
  - **feature** GGS-T62 Polish and release Studio 1.1
    - **story** GGS-T63 Owner signs off Studio 1.1 - wave 26
- **epic** GGS-T64 Finished-game content parity
  - **feature** GGS-T65 Finished-game content editors
    - **story** GGS-T66 Edit Duo supports - wave 27
    - **story** GGS-T67 Edit Commander advice and orders - wave 20
    - **story** GGS-T68 Edit enchanting and cosmetics - wave 19
  - **feature** GGS-T69 Polish and release Studio 1.2
    - **story** GGS-T70 Owner signs off the finished Studio - wave 28

### GridGame.Unity

- **epic** GG-T1941 The Tithe Moors, end to end
  - **feature** GG-T1987 The moors on the world map
    - **story** GG-T2002 Moors region data and art
      - **task** GG-T1743 Author moors region - wave 0
    - **story** GG-T2003 The map you travel on
      - **task** GG-T1722 Screen space route and markers - wave 0
      - **task** GG-T1724 Map tiles and edge fog - wave 0
      - **task** GG-T1725 Map nodes and labels - wave 1
      - **task** GG-T1726 Party markers - wave 2
      - **task** GG-T1729 Map clouds weather grade - wave 0
      - **task** GG-T1731 Location card - wave 0
      - **task** GG-T1739 Nav Campaign opens map - wave 0
      - **task** GG-T2053 Map markers and legend - wave 2
    - **story** GG-T2005 Battles on the road
      - **task** GG-T1711 Battle kinds in launcher - wave 0
      - **task** GG-T1713 Moors battles batch 1 - wave 0
  - **feature** GG-T1988 The whole loop, abbreviated
    - **story** GG-T2007 Quests and bounties on the map
      - **task** GG-T2055 Quests on the map - wave 3
      - **task** GG-T2057 Slice quest and bounty content - wave 4
    - **story** GG-T2008 Heal, craft, repair, equip in the loop
      - **task** GG-T2058 Healing on the road - wave 0
      - **task** GG-T2059 Crafting on slice pacing - wave 0
      - **task** GG-T2060 Repairing in the slice - wave 0
    - **story** GG-T2009 A boss and an ending
      - **task** GG-T2063 Slice ending and credits - wave 0
      - **task** GG-T2064 Slice balance by calculation - wave 5
- **epic** GG-T2343 Finished look and sound on every phone
  - **feature** GG-T1986 Design system: one look and feel
    - **story** GG-T2001 One complete icon set
      - **task** GG-T2052 Battle and map use the icon set - wave 6
  - **feature** GG-T1990 Every screen in the system, perfect labels and icons
    - **story** GG-T2013 Menu screens in the system
      - **task** GG-T1973 Stage select: region cards with an art strip, recommended level and ne - wave 0
      - **story** GG-T2084 Front door on the system
        - **task** GG-T2168 Front door uiaudit capture on iphone15pro (then galaxys25): python too - wave 0
      - **task** GG-T2086 Heroes on the system - wave 0
      - **task** GG-T2088 Journal screens on the system - wave 4
      - **task** GG-T2093 World map HUD on the system - wave 7
    - **story** GG-T2016 Perfect labels and icons
      - **task** GG-T2094 Label and icon audit tool - wave 7
      - **task** GG-T2095 Fix label findings on menus - wave 8
      - **task** GG-T2096 Fix label findings in battle and map - wave 8
      - **task** GG-T2097 Labels and icons sign-off - wave 11
      - **task** GG-T2150 uiaudit overlay states: capture dialogue box, coach card, Inspect card - wave 0
  - **feature** GG-T1991 Fits and runs well on every target phone
    - **story** GG-T2017 Every screen fits every shape
      - **task** GG-T2098 Fit on every iPhone shape - wave 8
      - **task** GG-T2099 Fit on every Galaxy shape - wave 9
      - **task** GG-T2100 Fit on the foldables - wave 10
    - **story** GG-T2018 Performance on the targets
      - **task** GG-T2103 Cut per-frame costs - wave 0
      - **task** GG-T2104 Texture memory ceiling - wave 1
      - **task** GG-T2105 OWNER: on-phone perf check - wave 2
  - **feature** GG-T1568 Audio and art complete
    - **task** GG-T1141 Owner listening pass on device speakers and headphones: music 0.6 vs S - wave 0
    - **task** GG-T1215 Art needing owner/artist: mixed-up male portraits (Prize Fighter, Pugi - wave 0
    - **task** GG-T462 Generate missing Suno tracks - wave 0
    - **task** GG-T463 Pick and buy SFX library - wave 0
    - **task** GG-T464 SFX library import - wave 1
    - **task** GG-T492 Generate gap art - wave 0
- **epic** GG-T1258 Front door and onboarding
  - **feature** GG-T1316 Studio splash and legal
    - **story** GG-T1317 Studio splash on launch
      - **task** GG-T1333 OWNER: logo and legal picks - wave 0
      - **task** GG-T1334 Apply logo and legal picks - wave 1
  - **feature** GG-T1989 Scripted prologue
    - **story** GG-T2010 Prologue story and script
      - **task** GG-T2067 Prologue Prose drafts - wave 1
      - **task** GG-T2068 OWNER: publish prologue texts - wave 2
      - **story** GG-T2131 Prologue location card text and codex entries: Name and Lore for the m
        - **task** GG-T2137 Prologue place cards: Name and Lore (place: description texts via pros - wave 1
    - **story** GG-T2012 Coach, flow and skip
      - **task** GG-T2077 Prologue onboarding steps - wave 0
      - **task** GG-T2078 Always-visible objective - wave 1
      - **task** GG-T2079 Coach: buy, equip, use a potion - wave 1
      - **task** GG-T2080 Coach: learn and use Sunder - wave 1
      - **task** GG-T2081 Coach: learn and cast Bolt - wave 1
      - **task** GG-T2082 Skip the prologue - wave 2
      - **task** GG-T2083 Harness prologue flow - wave 3
- **epic** GG-T1270 The story told
  - **feature** GG-T1474 Crawls and the story arc
    - **story** GG-T1518 Owner publishes the words
      - **task** GG-T1520 OWNER: publish Commander texts - wave 18
      - **task** GG-T1571 Push GG-T1565 rule drafts to Prose - wave 0
      - **task** GG-T1602 Push GG-T1434 Prose drafts once the Prose hub (127.0.0.1:5900) is up:  - wave 1
  - **feature** GG-T2207 War council of advisors
    - **task** GG-T2272 Audit final choice screen - wave 0
  - **feature** GG-T2232 Advisor full portraits
    - **story** GG-T2233 Every advisor has a portrait
      - **task** GG-T2235 OWNER: generate advisor portraits - wave 0
      - **task** GG-T2236 Frame and wire portraits - wave 1
- **epic** GG-T1257 Forming the team: Trust and cohesion
  - **feature** GG-T1259 Bonds foundation
    - **story** GG-T1266 Trust and cohesion rules
      - **task** GG-T1291 OWNER: review bonds design - wave 0
  - **feature** GG-T1265 Core cast bond content
    - **story** GG-T1288 Trusted voices in the story
      - **task** GG-T1381 OWNER: publish bond texts in Prose - wave 0
- **epic** GG-T1289 A fair caravan hub
  - **feature** GG-T1410 Roster acquisition and Summon
    - **story** GG-T1412 Summon design and owner numbers
      - **task** GG-T1414 OWNER: approve Summon numbers - wave 0
  - **feature** GG-T1441 Shop and offers
    - **story** GG-T1436 Minors and spending
      - **task** GG-T1439 OWNER: legal review of in-game purchase rules - wave 0
    - **story** GG-T1442 Monetization design and prices
      - **task** GG-T1445 OWNER: prices and new store products - wave 0
  - **feature** GG-T2219 Vendor menu and tile dialogue
    - **story** GG-T2220 One standard vendor screen
      - **task** GG-T2227 Vendor screen device audit - wave 0
    - **story** GG-T2228 Conversations use portrait tiles
      - **task** GG-T2231 Dialogue tiles device audit - wave 0
- **epic** GG-T1476 Convergence 1.0 on Google Play
  - **feature** GG-T1479 Release pipeline and versioning
    - **task** GG-T1163 GridGame.Unity on run menu - wave 1
    - **task** GG-T1164 GridGame C: cleanup - wave 2
    - **story** GG-T1486 One store readiness list
      - **task** GG-T1510 Final store readiness re-audit - wave 17
    - **story** GG-T1488 Scripted Play upload
      - **task** GG-T1528 OWNER: Play API service account - wave 1
  - **feature** GG-T2255 Coordinated Convergence moves
    - **story** GG-T2256 The repo moves
      - **task** GG-T2258 GitHub repo renames - wave 2
      - **task** GG-T2259 Local folder renames - wave 3
      - **task** GG-T2260 Tickets registration moves - wave 4
    - **story** GG-T2261 Other repos follow the move
      - **task** GG-T2262 MindAttic.Docs follows the move - wave 5
      - **task** GG-T2263 Workspace root follows the move - wave 5
  - **feature** GG-T1483 Privacy, legal and player data
    - **story** GG-T1500 Legal and support pages public
      - **task** GG-T1541 OWNER: Legal details and sign-off - wave 0
      - **task** GG-T1542 Host privacy, terms and support pages - wave 1
    - **story** GG-T1501 Policies and data erasure in game
      - **task** GG-T1543 Settings About and privacy section - wave 2
    - **story** GG-T1502 Consented crash reporting
      - **task** GG-T1545 OWNER: Pick crash reporting service - wave 0
      - **task** GG-T1546 Wire consented crash reporting - wave 6
  - **feature** GG-T1481 Google Play release
    - **story** GG-T1491 Play Console app and tracks
      - **task** GG-T1524 OWNER: Play developer account - wave 0
      - **task** GG-T1525 OWNER: Android upload keystore - wave 0
      - **task** GG-T1526 OWNER: Play app record and first upload - wave 1
      - **task** GG-T1527 OWNER: Play closed test, 12 testers x 14 days - wave 2
    - **story** GG-T1493 Play listing and app content
      - **task** GG-T1522 Store screenshots refresh, both stores - wave 3
      - **task** GG-T1529 OWNER: Play App content declarations - wave 4
      - **task** GG-T1530 OWNER: Enter Play store listing - wave 4
    - **story** GG-T1494 Play production launch
      - **task** GG-T1531 OWNER: Play production rollout - wave 18
    - **story** GG-T1506 Launch languages decided
      - **task** GG-T1552 OWNER: Launch languages and countries - wave 0
    - **task** GG-T1534 Review guidelines and Play policy audit - wave 3
  - **feature** GG-T1569 Release stability check, run once at RC
    - **task** GG-T1151 Player crashed (UnityPlayer, after Capture stopped) in Camp while foll - wave 0
    - **task** GG-T1570 Run the RC stability check - wave 19
    - **task** GG-T2167 Capture off unless the owner ticks GridGame in the Capture TaskIcon: t - wave 3
    - **task** GG-T596 Tune and record - wave 20
  - **feature** GG-T1992 Complete-product acceptance
    - **task** GG-T2107 Harness slice flow - wave 4
    - **task** GG-T2108 Acceptance run on iPhone 17 Pro - wave 12
    - **task** GG-T2109 Acceptance run on Galaxy S25 - wave 13
    - **task** GG-T2110 OWNER: play the slice - wave 14
- **epic** GG-T2275 The whole world
  - **feature** GG-T1763 Widen the world
    - **story** GG-T1764 Swamp and mountains regions
      - **task** GG-T1765 Swamp region - wave 22
      - **task** GG-T1766 Mountains region - wave 23
    - **story** GG-T1767 Remaining regions
      - **task** GG-T1768 Remaining regions plan - wave 24
  - **feature** GG-T2276 Battles for every region
    - **story** GG-T1714 Moors battles batch 2 - wave 15
    - **story** GG-T2277 New regions get battles - wave 15
  - **feature** GG-T1753 Hero side stories
    - **story** GG-T1754 Side story engine
      - **task** GG-T1755 Quest objective kinds - wave 15
      - **task** GG-T1756 Wild hero event - wave 16
      - **task** GG-T1757 Remove wits quiz - wave 17
    - **story** GG-T1758 Side story content
      - **task** GG-T1759 Holds side stories - wave 18
      - **task** GG-T1760 Street side stories - wave 19
      - **task** GG-T1761 Lantern side stories - wave 20
      - **task** GG-T1762 Fendark Wild Ember side stories - wave 21
  - **feature** GG-T2278 Polish and release 1.1
    - **story** GG-T2279 Ship 1.1 on Google Play - wave 15
- **epic** GG-T2280 iOS and cloud save
  - **feature** GG-T1482 Apple App Store release
    - **story** GG-T1495 Xcode export passes processing
      - **task** GG-T1532 iOS privacy manifest and export compliance - wave 16
      - **task** GG-T1533 iOS icon set and launch screen - wave 16
      - **task** GG-T479 iOS build pipeline - wave 17
    - **story** GG-T1496 App Store Connect and TestFlight
      - **task** GG-T1535 OWNER: Apple Developer Program - wave 16
      - **task** GG-T1536 OWNER: Paid Apps agreement, tax, banking - wave 17
      - **task** GG-T1537 OWNER: App ID and App Store Connect record - wave 17
      - **task** GG-T1538 OWNER: TestFlight build and sandbox purchase - wave 18
    - **story** GG-T1498 Review compliance and submission
      - **task** GG-T1539 OWNER: App Store submission - wave 19
  - **feature** GG-T500 Cloud save and transfer
    - **story** GG-T1115 Play Games Console setup - wave 16
    - **story** GG-T1116 Install Play Games plugin - wave 17
    - **story** GG-T1117 Cloud save phone check - wave 18
    - **story** GG-T1127 iCloud App ID setup - wave 18
    - **story** GG-T1128 iCloud Xcode build check - wave 19
    - **story** GG-T1129 iCloud save phone check - wave 20
  - **feature** GG-T2281 Polish and release 1.2
    - **story** GG-T2282 Ship 1.2 on both stores - wave 16
- **epic** GG-T2283 The finished game
  - **feature** GG-T1280 Duo supports
    - **story** GG-T1310 Duo support engine - wave 17
    - **story** GG-T1311 Duo supports for the core cast - wave 18
  - **feature** GG-T1453 The Commander in battle
    - **story** GG-T1459 The Commander gives advice
      - **task** GG-T1461 Commander advice card - wave 17
    - **story** GG-T1464 The Commander issues orders
      - **task** GG-T1465 Orders in Core - wave 17
      - **task** GG-T1466 Orders HUD and playback - wave 18
      - **task** GG-T1467 Bots issue orders - wave 18
      - **task** GG-T1468 Order tests written - wave 19
  - **feature** GG-T2284 The Enchantress returns
    - **story** GG-T2285 Enchanting in the game - wave 17
  - **feature** GG-T1452 Cosmetics and season pass
    - **story** GG-T1454 Cosmetics
      - **task** GG-T1458 Cosmetics on screen and wardrobe - wave 17
    - **story** GG-T1460 Season pass
      - **task** GG-T1462 Season pass rules - wave 17
      - **task** GG-T1463 Season pass screen - wave 18
  - **feature** GG-T2286 Polish and release 1.3
    - **story** GG-T2287 Ship the finished game - wave 17

### Hardware.ChiMesh

- **epic** HCM-T4 Node tooling ready
  - **feature** HCM-T5 Secured mesh channel
    - **task** HCM-T6 provision-node -Psk parameter - wave 0
    - **task** HCM-T7 Document the secured channel - wave 1
  - **feature** HCM-T8 Guide rebuilds a node
    - **task** HCM-T10 Refresh parts prices and links - wave 0
    - **task** HCM-T9 Drop stale README.htm references - wave 0
- **epic** HCM-T11 First node live
  - **feature** HCM-T12 Node built and provisioned
    - **task** HCM-T13 Order parts for one node - wave 0
    - **task** HCM-T14 Assemble and flash node - wave 1
    - **task** HCM-T15 Provision and healthcheck - wave 2
    - **task** HCM-T16 Fold build notes into guide - wave 3
  - **feature** HCM-T17 Solar power proven outdoors
    - **task** HCM-T18 Seven-day outdoor run - wave 3
    - **task** HCM-T19 Record observed power budget - wave 4
- **epic** HCM-T31 Multi-hop proven
  - **feature** HCM-T32 Nodes two and three
    - **story** HCM-T33 Build and provision two more nodes - wave 5
  - **feature** HCM-T34 Multi-hop proof
    - **story** HCM-T35 Place nodes out of direct range - wave 6
    - **story** HCM-T36 Record a multi-hop route - wave 7
  - **feature** HCM-T37 Winter power
    - **story** HCM-T38 Winter power verdict - wave 6
  - **feature** HCM-T39 Polish and release 1.1
    - **story** HCM-T40 Release 1.1 sign-off - wave 8
- **epic** HCM-T41 Disguised enclosure
  - **feature** HCM-T42 Enclosure design
    - **story** HCM-T43 Lamp-style enclosure design - wave 9
  - **feature** HCM-T44 Enclosure build
    - **story** HCM-T45 Rehouse a node - wave 10
  - **feature** HCM-T46 Polish and release 2.0
    - **story** HCM-T47 Release 2.0 sign-off - wave 11

### Hardware.Claudia

- **epic** HC-T4 Hardware in hand
  - **feature** HC-T5 Default build parts on hand
    - **task** HC-T6 Refresh prices and stock - wave 0
    - **task** HC-T7 Order default-build parts - wave 1
  - **feature** HC-T8 WonderEcho taught
    - **task** HC-T10 Record WonderEcho findings - wave 3
    - **task** HC-T9 Teach and probe WonderEcho - wave 2
- **epic** HC-T11 Talking device
  - **feature** HC-T12 Installs and passes healthcheck
    - **task** HC-T13 Run installer on real Pi - wave 2
    - **task** HC-T14 Converse from boot - wave 13
    - **task** HC-T45 Device keys from Vault - wave 1
  - **feature** HC-T15 As-built record
    - **task** HC-T16 Mark hardware row verified - wave 14
    - **task** HC-T17 Add claudia_vault.py to BIBLE - wave 15
- **epic** HC-T30 Speech and microphone options
  - **feature** HC-T31 Far-field microphone
    - **story** HC-T32 Verify the array microphone - wave 15
  - **feature** HC-T33 Cloud speech
    - **story** HC-T34 Verify OpenAI speech - wave 15
    - **story** HC-T35 Verify ElevenLabs voice - wave 15
- **epic** HC-T36 Portable and smart-home options
  - **feature** HC-T37 Battery build
    - **story** HC-T38 Verify the battery build - wave 15
  - **feature** HC-T39 Printed case
    - **story** HC-T40 Verify a printed case - wave 16
  - **feature** HC-T41 Smart-home plugs
    - **story** HC-T44 Voice control of a smart plug - wave 15
  - **feature** HC-T42 Polish and release 1.1
    - **story** HC-T43 Release 1.1 sign-off - wave 17

### IdeaCms

- **epic** IDEA-T94 Runs locally on the platform
  - **feature** IDEA-T97 Installed like every app
    - **task** IDEA-T89 IdeaCms on R: - wave 0
    - **task** IDEA-T90 IdeaCms C: cleanup - wave 1
  - **feature** IDEA-T98 Local data store
    - **task** IDEA-T104 Local SQL defaults - wave 0
  - **feature** IDEA-T99 Cloud-free codebase
    - **task** IDEA-T213 Drop MindAttic.Storage.Azure - wave 0
    - **task** IDEA-T88 Remove Azure leftovers after the 2026-11-26 decommission (MAT-T297): i - wave 0
  - **feature** IDEA-T102 Docs describe the local app
    - **task** IDEA-T20 docs/overview.md (the former README, now a generated wiki pointer per  - wave 0
  - **feature** IDEA-T103 Deployment docs current
    - **task** IDEA-T105 Local deployment docs - wave 0
- **epic** IDEA-T95 Pages render correctly and safely
  - **feature** IDEA-T100 Public pages render correctly
    - **task** IDEA-T38 /login looks half-styled: its heading renders in Times New Roman and o - wave 0
    - **task** IDEA-T49 Public /frontpage throws an IntersectionObserver rootMargin error on l - wave 0
  - **feature** IDEA-T101 Unsafe links refused
    - **task** IDEA-T7 IdeaBase.IsUnsafeUrl (src/MindAttic.Ideas.Abstractions/Bases.cs) only  - wave 0
- **epic** IDEA-T202 Authoring complete
  - **feature** IDEA-T203 Proven accessible themes
    - **story** IDEA-T204 Automated theme contrast test - wave 2
  - **feature** IDEA-T205 Inline theme override
    - **story** IDEA-T206 Inline theme tag override - wave 2
  - **feature** IDEA-T207 Composable brochure page
    - **story** IDEA-T208 Brochure as data page - wave 2
  - **feature** IDEA-T209 Paste-to-asset media
    - **story** IDEA-T210 Paste images as assets - wave 2
  - **feature** IDEA-T211 Polish and release 1.1
    - **story** IDEA-T212 IdeaCms 1.1 release - wave 2

### IdiotProof

- **epic** IP-T656 Formation arming on paper
  - **feature** IP-T659 Formation trigger arming
    - **task** IP-T634 Formation trigger config - wave 0
  - **feature** IP-T660 Catalyst classification
    - **task** IP-T635 Enable Haiku classification - wave 1
  - **feature** IP-T661 Paper shadow verdict
    - **task** IP-T636 Paper shadow comparison - wave 2
    - **task** IP-T669 Paper shadow go/no-go - wave 3
- **epic** IP-T657 Runs locally, reliably
  - **feature** IP-T662 Local SQL defaults
    - **task** IP-T667 Local SQL code defaults - wave 0
    - **task** IP-T668 Docs say local SQL - wave 1
  - **feature** IP-T663 R: deploy and run menu
    - **task** IP-T652 IdiotProof publish on deploy-lib - wave 1
    - **task** IP-T653 IdiotProof run menu and consumers - wave 2
    - **task** IP-T654 IdiotProof C: cleanup - wave 3
  - **feature** IP-T664 Hub reliability
    - **task** IP-T645 Hub error OperationDispatcher - wave 0
- **epic** IP-T658 Gapper causes understood
  - **feature** IP-T665 History backfill
    - **task** IP-T640 Backfill history gap - wave 0
  - **feature** IP-T666 Cause-and-effect report
    - **task** IP-T641 Cause-effect analysis - wave 1
  - **feature** IP-T743 Polish and release MS-25
    - **task** IP-T744 MS-25 sign-off - wave 4
- **epic** IP-T745 Execution fidelity
  - **feature** IP-T746 Fill-price reconciliation
    - **story** IP-T747 Record actual fills - wave 5
  - **feature** IP-T748 Order state as rows
    - **story** IP-T749 Track every order state - wave 5
  - **feature** IP-T750 Shorts proven on paper
    - **story** IP-T751 Prove shorts against Alpaca - wave 5
- **epic** IP-T752 Canonical strategy authoring
  - **feature** IP-T753 Model JSON from prose
    - **story** IP-T754 From-text emits canon - wave 5
  - **feature** IP-T755 Schema holds only live data
    - **story** IP-T756 Drop web-only columns - wave 5
  - **feature** IP-T757 Polish and release 1.1
    - **story** IP-T758 1.1 sign-off - wave 6
- **epic** IP-T759 Live formation gappers
  - **feature** IP-T760 Live BrokerMode for formation gappers
    - **story** IP-T761 Offer Live on a go verdict - wave 7
  - **feature** IP-T762 Gapper short leg
    - **story** IP-T763 Short leg on paper - wave 8
- **epic** IP-T764 Options trading proven
  - **feature** IP-T765 Paper options round trip
    - **story** IP-T766 Fill and close a paper option - wave 7
  - **feature** IP-T767 Multi-leg spreads
    - **story** IP-T768 Manual spreads - wave 8
  - **feature** IP-T769 Option legs in strategies
    - **story** IP-T770 Schema v2 option legs - wave 7
    - **story** IP-T771 Non-linear Risk Guardian - wave 8
  - **feature** IP-T772 Polish and release 1.2
    - **story** IP-T773 1.2 sign-off - wave 9
- **epic** IP-T774 Adaptive auto-strategies
  - **feature** IP-T775 Enough-information generation
    - **story** IP-T776 Generate when informed - wave 10
  - **feature** IP-T777 Intraday reversion and fade
    - **story** IP-T778 Reversion and fade templates - wave 11
  - **feature** IP-T779 Per-ticker parameters
    - **story** IP-T780 Parameters from behaviour - wave 11
  - **feature** IP-T781 Polish and release 2.0
    - **story** IP-T782 2.0 sign-off - wave 12

### JellyFinPoster

- **epic** JFP-T32 Reliable refresh
  - **feature** JFP-T34 Library selection
    - **task** JFP-T14 Library lookup (get_library_item_id) takes the first VirtualFolder who - wave 0
  - **feature** JFP-T35 Scheduler hand-off
    - **task** JFP-T8 Retire scripts/register_scheduled_task.ps1 and its README steps (job n - wave 0
- **epic** JFP-T33 JellyFinPoster 1.0 shipped
  - **feature** JFP-T36 Ships like every app
    - **task** JFP-T31 JellyFinPoster deploy plan - wave 0
  - **feature** JFP-T37 Docs current
    - **task** JFP-T6 Bring docs/overview.md (the former README; README.md is now a generate - wave 1

### JobHunt

- **epic** JH-T45 Proven hunt
  - **feature** JH-T47 LinkedIn search proven
    - **task** JH-T4 NUnit tests for LinkedInSearcher browser flow (JobHunt.Core/Boards/Lin - wave 0
  - **feature** JH-T48 Salary maths proven
    - **task** JH-T7 NUnit tests for JobPosting.AnnualizedSalary (JobHunt.Core/Jobs/JobPost - wave 0
- **epic** JH-T46 Runs like every MindAttic app
  - **feature** JH-T49 MindAttic.Log logging
    - **task** JH-T33 Log sink setup - wave 0
    - **task** JH-T34 Log events and exceptions - wave 1
    - **task** JH-T35 Log tests - wave 2
  - **feature** JH-T51 Installed like every app
    - **task** JH-T43 JobHunt C: cleanup - wave 0
  - **feature** JH-T50 Docs describe the app
    - **task** JH-T14 Bring docs/overview.md up to date with the code and the hunt-and-rank  - wave 0
- **epic** JH-T71 Job understanding
  - **feature** JH-T72 Read each job
    - **story** JH-T73 Jobs read into facts - wave 1
    - **story** JH-T74 Score on facts - wave 1
  - **feature** JH-T75 Resume prefill
    - **story** JH-T76 Prefill from my resume - wave 1
- **epic** JH-T77 Tailored documents
  - **feature** JH-T78 Documents per job
    - **story** JH-T79 Tailored resume and letter - wave 1
    - **story** JH-T80 No invented facts - wave 1
    - **story** JH-T81 My edits are kept - wave 1
  - **feature** JH-T82 Polish and release 2.0
    - **story** JH-T83 Owner signs off 2.0 - wave 1
- **epic** JH-T84 Apply
  - **feature** JH-T85 Easy Apply
    - **story** JH-T86 Questions first - wave 2
    - **story** JH-T87 Apply with a dry run - wave 2
    - **story** JH-T88 Daily cap - wave 2
- **epic** JH-T89 Tracking and scheduling
  - **feature** JH-T90 Track applications
    - **story** JH-T91 Status from LinkedIn - wave 2
    - **story** JH-T92 Outcomes and export - wave 2
  - **feature** JH-T93 Scheduled hunts
    - **story** JH-T94 Daily hunt - wave 2
  - **feature** JH-T95 Polish and release 3.0
    - **story** JH-T96 Owner signs off 3.0 - wave 2

### JoyceFit

- **epic** JF-T27 Go-live kit
  - **feature** JF-T28 Real details
    - **task** JF-T31 Fill in real details - wave 0
  - **feature** JF-T29 Print files
    - **task** JF-T32 Regenerate QR and PRINT PDFs - wave 1
  - **feature** JF-T30 Deck on small phones
    - **task** JF-T15 deck.htm: on very small phones (320x568) the fixed 100vh slides with o - wave 0

### KdpPublish

- **epic** KP-T26 Series 1 on Kindle
  - **feature** KP-T44 Every Series 1 book listed
    - **task** KP-T35 Submit The Cabal - wave 17
    - **task** KP-T49 List Read the Room - wave 17
    - **task** KP-T50 List Babineaux Guide - wave 17
    - **task** KP-T51 Record Series 1 ASINs - wave 18
  - **feature** KP-T45 Wiki links every book to Kindle
    - **task** KP-T36 Link wiki listings - wave 19
- **epic** KP-T43 Trustworthy publishing tool
  - **feature** KP-T46 New listings run unattended
    - **task** KP-T52 Vendor Prose.Core checkbox fix - wave 1
  - **feature** KP-T47 Bookshelf status trustworthy
    - **task** KP-T4 NUnit tests for bookshelf status mapping: extract MainWindow.StatusFro - wave 0
    - **task** KP-T5 NUnit tests for bookshelf scan parsing: extract ScanShelfAsync's JSON  - wave 1
  - **feature** KP-T48 Installs from the shared run menu
    - **task** KP-T41 KdpPublish C: cleanup - wave 0
  - **feature** KP-T56 Carries only licensed assets
    - **task** KP-T54 Amazon Ember font files are committed to the repo; licence likely forb - wave 0
- **epic** KP-T71 Every pressed book on Kindle
  - **feature** KP-T72 Later GLMZ seasons
    - **story** KP-T73 List later GLMZ books - wave 20
    - **story** KP-T74 Wiki links for later seasons - wave 21
  - **feature** KP-T75 Other universes
    - **story** KP-T76 Per-universe listings - wave 21
    - **story** KP-T77 Universe ASINs recorded - wave 22
  - **feature** KP-T83 Announces published books
    - **story** KP-T84 Each new listing is announced - wave 20
  - **feature** KP-T79 KdpPublish 2.0 polish and release
    - **story** KP-T80 Launch-mode parsing tests - wave 23
    - **story** KP-T81 Run-log formatting tests - wave 23
    - **story** KP-T82 2.0 docs and owner sign-off - wave 24

### MediaButler

- **epic** MB-T62 File-moving code proven
  - **feature** MB-T64 Stage tests
    - **task** MB-T4 NUnit tests for AuditLog (MediaButler/Pipeline/AuditLog.cs) with LOCAL - wave 0
    - **task** MB-T5 NUnit tests for FileBotStage (MediaButler/Pipeline/FileBotStage.cs), u - wave 0
  - **feature** MB-T65 Runner and CLI tests
    - **task** MB-T39 BaseSettings overlay tests - wave 0
    - **task** MB-T6 NUnit tests for Pipeline.PipelineRunner orchestration (MediaButler/Pip - wave 0
  - **feature** MB-T66 Catalog regression tests
    - **task** MB-T46 VariationCatalog tests - wave 0
    - **task** MB-T47 MasterVariations regression - wave 1
  - **feature** MB-T67 Shell guard tests
    - **task** MB-T42 Wpf PipelineRunner tests - wave 0
- **epic** MB-T63 MediaButler 5.0.0 released
  - **feature** MB-T68 Polish and release 5.0.0
    - **task** MB-T69 Release 5.0.0 docs - wave 2
- **epic** MB-T118 Every naming case
  - **feature** MB-T119 Date-based TV
    - **story** MB-T120 Daily shows by air date - wave 3
  - **feature** MB-T121 Anime absolute numbering
    - **story** MB-T122 Anime absolute episodes - wave 3
- **epic** MB-T123 Proven front doors and 6.0
  - **feature** MB-T124 Desktop shell verified
    - **story** MB-T125 Desktop suites on a runner - wave 3
  - **feature** MB-T126 Live integration harness
    - **story** MB-T127 Live FileBot and OpenSubtitles harness - wave 4
  - **feature** MB-T128 Polish and release 6.0.0
    - **story** MB-T129 Release 6.0.0 - wave 5

### MindAttic.Agency

- **epic** MAT-T319 Portfolio reset
  - **feature** MAT-T323 Per-repo charters and docs - wave 0
  - **feature** MAT-T325 Resume under control - wave 0
- **epic** MAT-T332 One coherent source
  - **feature** MAT-T334 Mirror matches Agency
    - **task** MAT-T217 Port mirror-only edits to Agency - wave 0
    - **task** MAT-T340 Port charter templates into Agency - wave 0
    - **task** MAT-T341 Sync mirror to zero drift - wave 1
  - **feature** MAT-T335 Rules match behaviour
    - **task** MAT-T107 Memory guard agent rule - wave 0
    - **task** MAT-T134 Agent standard 'Clean up after yourself': name the Orchestrator's Temp - wave 0
    - **task** MAT-T137 Agent standard: the hand-start instructions should run 'orchestrator c - wave 0
    - **task** MAT-T342 README covers every script - wave 0
    - **task** MAT-T358 Agency follows the move - wave 5
  - **feature** MAT-T336 No Azure tooling remains
    - **task** MAT-T253 Retire Azure wake tooling - wave 0
  - **feature** MAT-T337 Workspace root holds only live repos
    - **task** MAT-T11 Delete the retired codex-standard/ README.htm engine folder (build-rea - wave 0
    - **task** MAT-T49 docs/workspace-repos.json (workspace root) still lists two repos the L - wave 0
  - **feature** MAT-T479 The plan is checked against the source
    - **story** MAT-T480 Abstraction judged, not pattern-matched - wave 0
    - **story** MAT-T481 Coordinator briefs audited against the source - wave 0
    - **story** MAT-T482 Owner reviews agents' product calls - wave 0
- **epic** MAT-T333 Commit and hook safety
  - **feature** MAT-T338 Commit integrity
    - **task** MAT-T133 allocate docs drop autostash - wave 0
    - **task** MAT-T135 Concurrent commits swap messages - wave 0
    - **task** MAT-T158 commit-gate.py override_paths() uses lstrip('./'), which strips a dotf - wave 0
  - **feature** MAT-T339 Hooks and commands behave as documented
    - **task** MAT-T131 C:/Program Files/Git/crossrepo on = all - wave 0
    - **task** MAT-T164 Warn on wrong-account login folder - wave 0
- **epic** MAT-T256 Every app deploys one way to R:
  - **feature** MAT-T260 Per-repo deploy rollout
    - **story** MAT-T288 Pilot: Launcher on R:
      - **task** MAT-T289 Spot-check publish and deploy - wave 0
    - **story** MAT-T290 Plain .NET apps on R:
      - **task** TRC-T99 TaxRateCollector on R: - wave 2
      - **task** TT-T81 ThinkTank on R: - wave 2
    - **story** MAT-T291 Unity apps on R:
      - **task** MPU-T10 MindPuck.Unity on run menu - wave 2
      - **task** UC-T68 Unity.Cursory on R: - wave 2
      - **task** U.CHN-T118 Unity.Rea.Chain on R: - wave 2
      - **task** U.HARE-T137 Unity.Rea.Hare on R: - wave 2
      - **task** U.INC-T62 Unity.Rea.Incognito on R: - wave 2
      - **task** U.OVW-T108 Unity.Rea.Overworld on R: - wave 2
      - **task** U.VAN-T45 Unity.Rea.ProjectVania on R: - wave 2
      - **task** UQD-T102 QuickDuel Debug and Release verified - wave 2
      - **task** U.RICO-T174 Unity.Rea.Ricochet on R: - wave 2
    - **story** MAT-T292 Unreal apps on R:
      - **task** MIN-T8 MindPuck.Unreal on run menu - wave 1
      - **task** UE-T77 Unreal.Eve on R: - wave 0
      - **task** UNR-T127 Unreal.Playground on R: - wave 0
    - **story** MAT-T293 Special-case apps on R:
      - **task** RB-T305 Bloodlines exports on R: - wave 2
    - **story** MAT-T318 Mod-kind apps on R: - wave 0
  - **feature** MAT-T261 No C: deploys remain
    - **task** RB-T306 Bloodlines C: cleanup - wave 3
    - **task** UC-T69 Unity.Cursory C: cleanup - wave 3
    - **task** U.CHN-T119 Chain C: cleanup - wave 3
    - **task** UE-T78 Unreal.Eve C: cleanup - wave 2
    - **task** MAT-T294 Remove empty C:\Apps\MindAttic - wave 4
- **epic** MAT-T221 Public web hosted on Hetzner
  - **feature** MAT-T236 GitHub deploy pipeline
    - **story** MAT-T237 Reusable deploy workflow - wave 3
  - **feature** MAT-T458 Hosting polish and release
    - **story** MAT-T459 Owner signs off hosting - wave 0
- **epic** MAT-T450 Cross-CLI parity
  - **feature** MAT-T451 Verified non-Claude hooks
    - **story** MAT-T452 Kimi and agy deny enforcement - wave 1
    - **story** MAT-T453 Codex subagent and notification events - wave 1
  - **feature** MAT-T454 Claude-only abilities elsewhere
    - **story** MAT-T455 Research on non-Claude logins - wave 2
    - **story** MAT-T456 Same-session status wakeups - wave 0
  - **feature** MAT-T460 Parity polish and release
    - **story** MAT-T461 Owner signs off parity - wave 0

### MindAttic.Authentication

- **epic** M.AUTH-T51 Security invariants under test
  - **feature** M.AUTH-T53 Account rules proven
    - **task** M.AUTH-T11 NUnit tests for AuthBootstrapper.SeedAdminAsync and UserStore (Service - wave 0
    - **task** M.AUTH-T4 NUnit tests for MfaEnrollmentService (Services/MfaEnrollmentService.cs - wave 0
    - **task** M.AUTH-T5 NUnit tests for PasswordChangeService (Services/PasswordChangeService. - wave 0
  - **feature** M.AUTH-T54 Revoked sessions stay revoked
    - **task** M.AUTH-T6 NUnit tests for CookieValidation.ValidateAsync (Web/CookieValidation.c - wave 0
    - **task** M.AUTH-T7 NUnit tests for MaRevalidatingAuthenticationStateProvider.ValidateAuth - wave 0
  - **feature** M.AUTH-T55 HTTP surface proven
    - **task** M.AUTH-T10 NUnit tests for DevAuthBypass (Web/DevAuthBypass.cs, Debug/MA_DEV_AUTH - wave 0
    - **task** M.AUTH-T8 NUnit tests for the /_ma-auth endpoints in Web/AuthEndpoints.cs via a  - wave 0
    - **task** M.AUTH-T9 NUnit tests for UseMindAtticAuthentication middleware (Web/MindAtticAu - wave 0
- **epic** M.AUTH-T52 Every host signs in safely
  - **feature** M.AUTH-T56 Invitation accept gate
    - **story** M.AUTH-T124 Invitation email sets a password - wave 0
    - **task** M.AUTH-T38 Let the host refuse an invitation acceptance with its own message - wave 0
  - **feature** M.AUTH-T57 Docs match the library
    - **task** M.AUTH-T17 Bring docs/overview.md (the former README) and BIBLE section 6/7 up to - wave 1
  - **feature** M.AUTH-T66 MFA setup works in every host
    - **task** M.AUTH-T63 Revert MaMfaSetup's 6 OTP boxes back to one plain text field -- too ma - wave 0
  - **feature** M.AUTH-T67 Polish and release 9.x
    - **task** M.AUTH-T68 Pack the proven release - wave 2
    - **task** M.AUTH-T69 Owner sign-off: no partial rows - wave 3
- **epic** M.AUTH-T107 Fail-closed wiring and provisioning
  - **feature** M.AUTH-T108 Middleware order asserted
    - **story** M.AUTH-T109 Startup filter checks order - wave 4
  - **feature** M.AUTH-T110 Secrets provisioned into Vault
    - **story** M.AUTH-T111 Provision auth secrets - wave 4
    - **story** M.AUTH-T112 Rotate the pepper - wave 5
  - **feature** M.AUTH-T113 Signed reproducible package
    - **story** M.AUTH-T114 Deterministic signed pack - wave 4
  - **feature** M.AUTH-T115 Polish and release 10.0
    - **story** M.AUTH-T116 Release 10.0 - wave 6
- **epic** M.AUTH-T117 Phishing-resistant MFA
  - **feature** M.AUTH-T118 Passkeys as a second factor
    - **story** M.AUTH-T119 Register a passkey - wave 7
    - **story** M.AUTH-T120 Sign in with a passkey - wave 8
    - **story** M.AUTH-T121 Manage passkeys - wave 8
  - **feature** M.AUTH-T122 Polish and release 11.0
    - **story** M.AUTH-T123 Release 11.0 - wave 9
- **epic** M.AUTH-T125 Sign in with an institution
  - **feature** M.AUTH-T126 SAML and OIDC single sign-on
    - **story** M.AUTH-T127 Institution single sign-on - wave 0

### MindAttic.Browser

- **epic** M.BRWS-T47 Crashes leave a diagnosis
  - **feature** M.BRWS-T48 Crash detail in the shared log
    - **task** M.BRWS-T10 Log to MindAttic.Log: the app writes startup, user actions that change - wave 0
- **epic** M.BRWS-T49 1.0 release
  - **feature** M.BRWS-T50 Docs match 1.0
    - **task** M.BRWS-T9 docs/overview.md presents MindAttic.Browser 1.0 as released: status ba - wave 1

### MindAttic.Components

- **epic** M.COMP-T244 One Button
  - **feature** M.COMP-T247 Pixel-perfect baselines
    - **task** M.COMP-T255 Legacy button baselines - wave 0
  - **feature** M.COMP-T248 Button presets
    - **task** M.COMP-T119 MaStatCard/MaSmallStat (Theme.xaml:334) hard-codes Height=74, which cl - wave 1
    - **task** M.COMP-T256 Command button presets - wave 1
    - **task** M.COMP-T257 Tile and stat presets - wave 2
    - **task** M.COMP-T258 Pill and pin toggle presets - wave 1
- **epic** M.COMP-T245 Consumer parity, no local styles
  - **feature** M.COMP-T249 Combo and chip
    - **task** M.COMP-T120 Add MaCombo: a themed ComboBox style (chevron glyph with a Segoe Fluen - wave 0
    - **task** M.COMP-T202 Chip style - wave 0
  - **feature** M.COMP-T250 Lists and grids
    - **task** M.COMP-T200 Drag-reorder MaRowList - wave 0
    - **task** M.COMP-T201 GridView styles - wave 0
    - **task** M.COMP-T55 WPF: a virtualizing list (MaVirtualList style or control): MaList/MaRo - wave 0
  - **feature** M.COMP-T251 Menus
    - **task** M.COMP-T191 Dropdown items hide checked state - wave 0
    - **task** M.COMP-T59 Add a real right-click context menu WPF control (e.g. MindAttic.Compon - wave 0
- **epic** M.COMP-T246 Every release proven
  - **feature** M.COMP-T252 Controls proven by tests
    - **task** M.COMP-T198 Test projects on NUnit - wave 0
  - **feature** M.COMP-T253 Only green builds publish
    - **task** M.COMP-T203 CI workflow - wave 1
    - **task** M.COMP-T204 Publish CI gate - wave 2
  - **feature** M.COMP-T254 Docs match the package
    - **task** M.COMP-T259 README current state - wave 0
- **epic** M.COMP-T262 Web package verified
  - **feature** M.COMP-T263 Site build idempotency
    - **story** M.COMP-T264 Idempotent build check - wave 3
  - **feature** M.COMP-T265 Component-level checks
    - **story** M.COMP-T266 Component specs for site components - wave 3
  - **feature** M.COMP-T267 Web polish and release
    - **story** M.COMP-T268 Web release tag - wave 4
- **epic** M.COMP-T269 Unity package finished
  - **feature** M.COMP-T270 Consumer verification
    - **story** M.COMP-T271 Games pin a tagged package - wave 5
    - **story** M.COMP-T272 EditMode coverage of controls - wave 5
  - **feature** M.COMP-T273 Unity polish and release
    - **story** M.COMP-T274 Unity 1.1.0 release - wave 6
  - **feature** M.COMP-T289 Unity controls a game can theme
    - **story** M.COMP-T290 Games theme the shared controls - wave 5

### MindAttic.Deploy

- **epic** M.DPLY-T42 Every target deploys cleanly
  - **feature** M.DPLY-T43 Only live targets enabled
    - **task** M.DPLY-T18 projects.json app 'cursory' is enabled but mindattic/Cursory is archiv - wave 0
    - **task** M.DPLY-T19 projects.json app 'personagallery' is enabled but its sourceDir ../Min - wave 0
    - **task** M.DPLY-T48 Disable Azure app targets - wave 0
  - **feature** M.DPLY-T44 Sites pipeline proven
    - **task** M.DPLY-T49 Clean deploy dry runs - wave 1
    - **story** M.DPLY-T78 Ships MediaWiki sites - wave 0
  - **feature** M.DPLY-T46 Every run traceable
    - **task** M.DPLY-T13 Log to MindAttic.Log (3.0.0): every app/CLI entry point writes to the  - wave 0
  - **feature** M.DPLY-T77 Polish and release Deploy 1.0
    - **task** M.DPLY-T12 docs/overview.md and docs/BIBLE.md describe the post-Azure tool: root  - wave 2
- **epic** M.DPLY-T68 Apps deploy to the server
  - **feature** M.DPLY-T69 Apps deploy to the server
    - **story** M.DPLY-T70 Re-enable server app targets - wave 4
  - **feature** M.DPLY-T71 Vault in both front doors
    - **story** M.DPLY-T72 Node reads the Vault - wave 0
  - **feature** M.DPLY-T73 Deploy engine proven
    - **story** M.DPLY-T74 Plain modes tested - wave 0
  - **feature** M.DPLY-T75 Polish and release 2.0
    - **story** M.DPLY-T76 Release Deploy 2.0 - wave 5

### MindAttic.Docs

- **epic** MAD-T12 The hub explains the whole ecosystem
  - **feature** MAD-T13 The hub documents itself
    - **task** MAD-T14 Hub docs - wave 0
  - **feature** MAD-T15 The source on the wiki
    - **task** MAD-T16 Ecosystem pages in the hub - wave 0
  - **feature** MAD-T17 Every active repo present
    - **task** MAD-T18 Coverage report - wave 0
  - **feature** MAD-T19 Polish and release 1.0
    - **task** MAD-T20 Owner sign-off: the hub - wave 1
  - **?** MAD-T21 MS-165 check #1 (exists) fails: The wiki page MindAttic.Docs exists - wave 0
  - **?** MAD-T22 MS-165 check #2 (exists) fails: The hub front page links ECOSYSTEM and - wave 0

### MindAttic.Export

- **epic** M.EXPT-T49 Figures keep their captions
  - **feature** M.EXPT-T50 Caption keeps with figure
    - **task** M.EXPT-T34 Figure captions split from their image at page breaks: keep the bold ' - wave 0
  - **feature** M.EXPT-T51 Book glossary blank leaf
    - **task** M.EXPT-T25 A docx book whose final chapter ends on a tenet page and that has a gl - wave 0
- **epic** M.EXPT-T52 7.0 proven on a dissertation
  - **feature** M.EXPT-T53 Package 7.0.0
    - **task** M.EXPT-T54 Pack Export 7.0.0 - wave 1
  - **feature** M.EXPT-T55 Dissertation verification
    - **task** M.EXPT-T56 Re-export SET on 7.0.0 - wave 2
- **epic** M.EXPT-T71 Real nested lists
  - **feature** M.EXPT-T72 Real nested lists
    - **story** M.EXPT-T73 Nested lists render nested - wave 3
  - **feature** M.EXPT-T74 Export 8.0 polish and release
    - **story** M.EXPT-T75 Export 8.0.0 released - wave 4

### MindAttic.Helpers

- **epic** M.HELP-T29 Helpers on the local feed
  - **feature** M.HELP-T30 Library package
    - **task** M.HELP-T31 Pack Helpers 1.0.0 - wave 0
  - **feature** M.HELP-T32 ascii-align tool
    - **task** M.HELP-T33 Pack ascii-align tool - wave 0

### MindAttic.Launcher

- **epic** M.LNCH-T151 Runs from R:
  - **feature** M.LNCH-T152 R: deploy verified
    - **task** M.LNCH-T150 Launcher Debug and Release verified - wave 0
  - **feature** M.LNCH-T153 No C: deploys remain
    - **task** M.LNCH-T146 Launcher C: cleanup - wave 1
  - **feature** M.LNCH-T161 Docs describe the R: layout
    - **task** M.LNCH-T164 Refresh README and BIBLE - wave 1
  - **feature** M.LNCH-T162 Code comments name current exes
    - **task** M.LNCH-T165 Fix stale exe comments - wave 0
- **epic** M.LNCH-T154 Local-only backup
  - **feature** M.LNCH-T155 Backups stay local
    - **task** M.LNCH-T163 Remove Azure blob upload - wave 0
  - **feature** M.LNCH-T156 Backup menu names the Scheduler
    - **task** M.LNCH-T75 Scheduled Backup menu still says the nightly backup lives in 'MindAtti - wave 0
  - **feature** M.LNCH-T215 No Azure menu
    - **task** M.LNCH-T216 Remove the Azure menu - wave 0
- **epic** M.LNCH-T157 Agent credentials
  - **feature** M.LNCH-T158 Provider API keys
    - **task** M.LNCH-T96 Codex CLIs never get OPENAI_API_KEY from Vault: ProviderCredentials lo - wave 1
  - **feature** M.LNCH-T159 Login moves carry the token
    - **task** M.LNCH-T70 Restart-resume that moves a Claude tab to another login (control pipe  - wave 0
- **epic** M.LNCH-T217 Every flow verified
  - **feature** M.LNCH-T218 Open Project Tab spec
    - **story** M.LNCH-T219 Pure tab spec - wave 1
    - **story** M.LNCH-T220 Provider picker tested - wave 2
  - **feature** M.LNCH-T221 Menu smoke tests
    - **story** M.LNCH-T222 Backup, Commit and Settings smoke - wave 0
    - **story** M.LNCH-T223 Tickets menu tested - wave 0
  - **feature** M.LNCH-T224 Command exit codes
    - **story** M.LNCH-T225 host exit codes - wave 0
    - **story** M.LNCH-T226 commit over a temp repo - wave 0
  - **feature** M.LNCH-T227 Polish and release 1.1
    - **story** M.LNCH-T228 Docs match 1.1 - wave 0
    - **story** M.LNCH-T229 Owner signs off 1.1 - wave 0

### MindAttic.Legion

- **epic** M.LEGN-T62 Legion is trustworthy
  - **feature** M.LEGN-T65 Panel health reported truthfully
    - **task** M.LEGN-T26 Mistral answers or leaves the panel - wave 0
  - **feature** M.LEGN-T6 Voting arithmetic proven
    - **task** M.LEGN-T52 Tally tests - wave 0
    - **task** M.LEGN-T53 Refill tests - wave 0
    - **task** M.LEGN-T54 Judge path tests - wave 0
  - **feature** M.LEGN-T64 Decisions and breaker proven
    - **task** M.LEGN-T5 NUnit tests for LlmVotingService.DecideAsync and CreatePanel: DecideAs - wave 0
    - **task** M.LEGN-T7 NUnit tests for LegionClient Claude thinking helpers: ClaudeModelDefau - wave 0
    - **task** M.LEGN-T9 NUnit tests for CircuitBreaker (Services/CircuitBreaker.cs) as a unit: - wave 0
  - **feature** M.LEGN-T129 Credentials only from Vault
    - **task** M.LEGN-T130 Vault-only key lookup - wave 1
    - **task** M.LEGN-T131 Health check via Vault - wave 3
  - **feature** M.LEGN-T132 Fails over across a provider's keys
    - **story** M.LEGN-T133 Calls survive a dead key - wave 0
- **epic** M.LEGN-T63 Legion 28 released
  - **feature** M.LEGN-T66 Published to nuget.org
    - **task** M.LEGN-T20 docs/overview.md and docs/BIBLE.md describe Legion 28 as it is: versio - wave 1
    - **task** M.LEGN-T68 Publish Legion 28 to nuget.org - wave 8
    - **task** M.LEGN-T72 README pointer to docs wiki - wave 0
  - **feature** M.LEGN-T67 legion.exe on the run menu
    - **task** M.LEGN-T58 Legion on shared run menu - wave 1
- **epic** M.LEGN-T114 Legion 29: every surface proven
  - **feature** M.LEGN-T115 Library surface proven
    - **story** M.LEGN-T116 Runtime config resolver tests - wave 9
    - **story** M.LEGN-T117 Document input tests - wave 0
    - **story** M.LEGN-T118 DI registration tests - wave 0
  - **feature** M.LEGN-T119 Psychometrics proven
    - **story** M.LEGN-T120 Psychometric assessor tests - wave 0
    - **story** M.LEGN-T121 Psychometrics command tests - wave 0
  - **feature** M.LEGN-T122 CLI dispatch proven
    - **story** M.LEGN-T123 Top-level dispatch tests - wave 0
  - **feature** M.LEGN-T134 Fake provider for spend-free tests
    - **story** M.LEGN-T135 Apps test against a fake provider - wave 0
  - **feature** M.LEGN-T125 Polish and release 29
    - **story** M.LEGN-T126 Docs match 29 - wave 0
    - **story** M.LEGN-T127 Publish Legion 29 - wave 10
    - **story** M.LEGN-T128 Owner sign-off on 29 - wave 11
- **epic** M.LEGN-T136 Every model call goes through Legion
  - **feature** M.LEGN-T137 Speech, image and video generation
    - **story** M.LEGN-T138 Generated media through Legion - wave 12
  - **feature** M.LEGN-T139 Callable from any client
    - **story** M.LEGN-T140 Devices call Legion - wave 12
  - **feature** M.LEGN-T141 Polish and release 30
    - **story** M.LEGN-T142 Legion 30 released - wave 13

### MindAttic.Log

- **epic** M.LOGS-T38 Logging never takes an app down
  - **feature** M.LOGS-T39 SQLite sink resilience
    - **task** M.LOGS-T5 NUnit tests for MindAtticSqliteSink batching and M.LOGS-LAW-3 resilien - wave 0
  - **feature** M.LOGS-T40 Registration validation
    - **task** M.LOGS-T6 NUnit tests for LoggerConfigurationExtensions.WriteToMindAtticLog and  - wave 0
- **epic** M.LOGS-T41 Shared SQL Server log store
  - **feature** M.LOGS-T42 Package 4.0.0
    - **task** M.LOGS-T43 Pack Log 4.0.0 - wave 0
  - **feature** M.LOGS-T44 Docs name every store
    - **task** M.LOGS-T45 BIBLE covers SQL Server store - wave 1
    - **task** M.LOGS-T8 MIGRATION.md is missing IdiotProof, JobHunt, TaxRateCollector and the  - wave 1
- **epic** M.LOGS-T58 Logs are searchable
  - **feature** M.LOGS-T59 Search and issue grouping
    - **story** M.LOGS-T60 Find and group failures - wave 1
  - **feature** M.LOGS-T61 Polish and release 5.0
    - **story** M.LOGS-T62 Log 5.0 released - wave 2

### MindAttic.Media.Capture

- **epic** M.CAPT-T230 Recording correctness
  - **feature** M.CAPT-T233 Session and manifest
    - **task** M.CAPT-T47 Session end time is read before the tape stops, dropping the last ~0.5 - wave 0
    - **task** M.CAPT-T48 A finalizer running mid-session can overwrite the session manifest - wave 0
    - **task** M.CAPT-T50 With the kill switch off (engine disabled) and session recording on, a - wave 0
  - **feature** M.CAPT-T234 Tape and export
    - **task** M.CAPT-T49 ffmpeg runs without redirected stdin, so console keystrokes can abort  - wave 0
    - **task** M.CAPT-T59 A non-session tape replaced after its encoder died is never deleted (E - wave 0
    - **task** M.CAPT-T67 An event raised on a tape that was later replaced still gets the wrong - wave 0
  - **feature** M.CAPT-T235 Agent and sources
    - **task** M.CAPT-T244 Fails on main: MindAttic.Media.Capture.Windows.Tests.FrameRingTests.Fr - wave 0
    - **task** M.CAPT-T51 'capture save' ends a running 'serve' session - wave 0
    - **task** M.CAPT-T52 WgcWindowSource.StopAsync still races a running frame callback: 0f553e - wave 0
    - **task** M.CAPT-T64 Tray app: a screenshot taken in the same second another engine starts  - wave 0
- **epic** M.CAPT-T252 Per-app capture profiles
  - **feature** M.CAPT-T253 Profiles in the tray
    - **task** M.CAPT-T247 Fails on main: MindAttic.Media.Capture.Windows.Tests.TraySettingsTests - wave 0
    - **story** M.CAPT-T248 Per-app profiles in one place
      - **task** M.CAPT-T254 Tray app profiles - wave 0
      - **task** M.CAPT-T255 Unity plugin reads its profile - wave 1
      - **task** M.CAPT-T256 Unreal plugin reads its profile - wave 2
- **epic** M.CAPT-T232 Runs from the standard install
  - **feature** M.CAPT-T238 Installed and redeployed from R:
    - **task** M.CAPT-T228 MindAttic.Media.Capture on R: - wave 0
    - **task** M.CAPT-T53 Redeploy waits for a recording - wave 1
  - **feature** M.CAPT-T239 No old installs or stray paths
    - **task** M.CAPT-T229 Capture C: cleanup - wave 1
    - **task** M.CAPT-T250 Media.Capture follows the move - wave 5
    - **task** M.CAPT-T71 Untrack worktree gitlinks - wave 0
- **epic** M.CAPT-T306 App-only audio
  - **feature** M.CAPT-T307 Per-process audio
    - **story** M.CAPT-T308 App audio is the app's own - wave 6
- **epic** M.CAPT-T309 Only current roots and names
  - **feature** M.CAPT-T310 Legacy roots and names
    - **story** M.CAPT-T311 Stop reading old roots - wave 6
    - **story** M.CAPT-T312 Drop the old agent name - wave 7
- **epic** M.CAPT-T313 Release 1.2
  - **feature** M.CAPT-T314 Polish and release
    - **story** M.CAPT-T315 Ship Media.Capture 1.2 - wave 8

### MindAttic.Orchestrator

- **epic** M.ORCH-T2350 Allocation runs correctly unattended
  - **feature** M.ORCH-T2355 Safe shared-checkout landing
    - **task** M.ORCH-T2132 Stale private index reverts - wave 0
  - **feature** M.ORCH-T2356 Pace hook robustness
    - **task** M.ORCH-T2347 AgentGate.cs claude_config(): a lock held past its ~1s retry budget st - wave 0
- **epic** M.ORCH-T2351 Week-long stability
  - **feature** M.ORCH-T2357 Tunables as Vault settings
    - **task** M.ORCH-T2364 Vault tunables: Sessions and Setup - wave 0
    - **task** M.ORCH-T2365 Vault tunables: Budget and Scheduling - wave 1
    - **task** M.ORCH-T2366 Vault tunables: Activity, Status, rest - wave 2
  - **feature** M.ORCH-T2358 Lean dashboard
    - **task** M.ORCH-T768 Follow-up to M.ORCH-T763: remove the Repos-tile view model the dashboa - wave 0
  - **feature** M.ORCH-T2359 Week-run evidence
    - **task** M.ORCH-T2367 Week-run report command - wave 0
  - **feature** M.ORCH-T2363 Audit reports are complete
    - **task** M.ORCH-T2335 DuplicationAudit window cap - wave 0
  - **feature** M.ORCH-T2377 Main suite stays green
    - **task** M.ORCH-T2368 Fails on main: MindAttic.Orchestrator.Tests.TimelapseCaptureTests.A_mi - wave 0
    - **task** M.ORCH-T2369 Fails on main: MindAttic.Orchestrator.Tests.BranchBuildsTests.Each_wor - wave 0
    - **task** M.ORCH-T2371 Fails on main: MindAttic.Orchestrator.Tests.LinkProbeTests.A_source_th - wave 0
    - **task** M.ORCH-T2372 Fails on main: MindAttic.Orchestrator.Tests.AgentGateTests.A_commented - wave 0
    - **task** M.ORCH-T2373 Fails on main: MindAttic.Orchestrator.Tests.PlanningTests.A_reserved_t - wave 0
    - **task** M.ORCH-T2374 Fails on main: MindAttic.Orchestrator.Tests.LampSettingsTests.EverySet - wave 0
    - **task** M.ORCH-T2379 Fails on main: MindAttic.Orchestrator.Tests.SchedulerTests.A_task_unde - wave 0
    - **task** M.ORCH-T2389 Fails on main: MindAttic.Orchestrator.Tests.SidebarTicketsTests.The_si - wave 0
    - **task** M.ORCH-T2390 Fails on main: MindAttic.Orchestrator.Tests.LampSettingsTests.The_mani - wave 0
    - **task** M.ORCH-T2391 Fails on main: MindAttic.Orchestrator.Tests.SettingsModalTests.A_singl - wave 0
- **epic** M.ORCH-T2352 Runs local-first from R:
  - **feature** M.ORCH-T2360 R: layout and run menu
    - **task** M.ORCH-T2250 Orchestrator R: layout decision - wave 1
  - **feature** M.ORCH-T2361 Consumers moved, C: removed
    - **task** M.ORCH-T2252 Orchestrator consumers on R: - wave 0
    - **task** M.ORCH-T2253 Orchestrator C: cleanup - wave 1
  - **feature** M.ORCH-T2421 No Azure paths remain
    - **task** M.ORCH-T2422 Remove the Azure SQL probe - wave 0
    - **task** M.ORCH-T2423 Remove Azure menu, export and kickstart - wave 1
  - **task** M.ORCH-T2419 Orchestrator follows the move - wave 5
- **epic** M.ORCH-T2475 Jobs and pipelines
  - **feature** M.ORCH-T2476 Jobs from a goal
    - **story** M.ORCH-T2477 Start a job from a goal - wave 1
    - **story** M.ORCH-T2478 First pipelines - wave 1
  - **feature** M.ORCH-T2479 Typed handoffs
    - **story** M.ORCH-T2480 Schema-checked handoffs - wave 0
    - **story** M.ORCH-T2481 Goal ancestry and constitution - wave 0
  - **feature** M.ORCH-T2482 Unit event log and failure ladder
    - **story** M.ORCH-T2483 Unit event log - wave 0
    - **story** M.ORCH-T2484 Failure ladder and quarantine - wave 0
  - **feature** M.ORCH-T2522 Job and ticket events travel over Relay
    - **story** M.ORCH-T2523 Events reach every app over Relay - wave 4
- **epic** M.ORCH-T2485 Job scheduler and recovery
  - **feature** M.ORCH-T2486 Capacity pool and admission
    - **story** M.ORCH-T2487 One admission check - wave 0
    - **story** M.ORCH-T2488 Managed CLI pool - wave 0
  - **feature** M.ORCH-T2489 Waves, proof and review
    - **story** M.ORCH-T2490 Waves and soft file claims - wave 0
    - **story** M.ORCH-T2491 Proof before close - wave 0
    - **story** M.ORCH-T2492 Two-stage review and bisect - wave 0
  - **feature** M.ORCH-T2493 Pause, resume and recovery
    - **story** M.ORCH-T2494 Pause and resume - wave 0
    - **story** M.ORCH-T2495 Restart report and stall rules - wave 0
- **epic** M.ORCH-T2496 Governance and jobs view
  - **feature** M.ORCH-T2497 Spend per job
    - **story** M.ORCH-T2498 Job budget - wave 0
  - **feature** M.ORCH-T2499 Jobs view
    - **story** M.ORCH-T2500 Jobs view - wave 0
  - **feature** M.ORCH-T2501 Polish and release 2.0
    - **story** M.ORCH-T2502 Release 2.0 - wave 0
- **epic** M.ORCH-T2503 Experts and many models
  - **feature** M.ORCH-T2504 Model per kind of work
    - **story** M.ORCH-T2505 Capability table - wave 1
    - **story** M.ORCH-T2506 Cross-vendor review - wave 1
  - **feature** M.ORCH-T2507 Other vendors' CLIs
    - **story** M.ORCH-T2508 Runtime adapters - wave 0
  - **feature** M.ORCH-T2509 Expert routing
    - **story** M.ORCH-T2510 Route to the best expert - wave 0
    - **story** M.ORCH-T2511 Lessons and knowledge packs - wave 0
  - **feature** M.ORCH-T2512 Triage role
    - **story** M.ORCH-T2513 Triage new tickets - wave 0
- **epic** M.ORCH-T2514 Jobs across repos
  - **feature** M.ORCH-T2515 Repo graph and contracts
    - **story** M.ORCH-T2516 Repo graph - wave 0
    - **story** M.ORCH-T2517 Contract-first units - wave 0
  - **feature** M.ORCH-T2518 Cross-repo integration gate
    - **story** M.ORCH-T2519 Integration gate and workspace board - wave 0
  - **feature** M.ORCH-T2520 Polish and release 3.0
    - **story** M.ORCH-T2521 Release 3.0 - wave 0

### MindAttic.Psst

- **epic** M.PSST-T51 Every notification arrives
  - **feature** M.PSST-T52 Texts reach the phone
    - **task** M.PSST-T30 Email-to-SMS Gmail SMTP auth rejected: 'Username and Password not acce - wave 0
  - **feature** M.PSST-T53 Every send traceable
    - **task** M.PSST-T17 Log to MindAttic.Log (3.0.0): every app/CLI entry point writes to the  - wave 0
  - **feature** M.PSST-T69 Polish and release Psst
    - **task** M.PSST-T16 Bring docs/overview.md up to date with the code as it is now (what it  - wave 1
    - **task** M.PSST-T57 Refresh the BIBLE - wave 1

### MindAttic.Relay

- **epic** M.RLY-T80 A local message bus runs
  - **feature** M.RLY-T83 Install and run server
    - **task** M.RLY-T39 Pinned server download - wave 1
    - **task** M.RLY-T40 Server config and TLS - wave 2
    - **task** M.RLY-T41 Status and uninstall - wave 3
    - **task** M.RLY-T91 Solution scaffold - wave 0
  - **feature** M.RLY-T84 Per-app credentials
    - **task** M.RLY-T69 creds issue and list - wave 3
  - **feature** M.RLY-T85 Diagnostics CLI
    - **task** M.RLY-T47 Relay CLI monitoring - wave 4
- **epic** M.RLY-T81 Apps exchange typed messages
  - **feature** M.RLY-T86 Contracts package
    - **task** M.RLY-T49 Proto definitions - wave 0
    - **task** M.RLY-T50 Subjects class - wave 0
    - **task** M.RLY-T51 Envelope and headers - wave 0
  - **feature** M.RLY-T87 Client library
    - **task** M.RLY-T42 Client connection and DI - wave 1
    - **task** M.RLY-T67 Publish and subscribe - wave 2
    - **task** M.RLY-T68 Request, serve, KV - wave 3
- **epic** M.RLY-T82 Orchestrator and Tickets talk over Relay
  - **feature** M.RLY-T88 Orchestrator side
    - **task** M.RLY-T44 Orchestrator on Relay - wave 4
  - **feature** M.RLY-T89 Tickets.Desktop side
    - **task** M.RLY-T45 Tickets Desktop on Relay - wave 5
  - **feature** M.RLY-T90 Relay standard and docs
    - **task** M.RLY-T71 Standard and tests - wave 6
    - **task** M.RLY-T92 Ship Relay 1.0 - wave 7
- **epic** M.RLY-T98 Producers never lose messages
  - **feature** M.RLY-T99 Outbox package
    - **story** M.RLY-T100 Transactional outbox - wave 8
  - **feature** M.RLY-T101 KdpPublish announces books
    - **story** M.RLY-T102 Book published event - wave 9
    - **story** M.RLY-T103 Prose refreshes on publish - wave 10
  - **feature** M.RLY-T104 Key-value state
    - **story** M.RLY-T105 Key-value buckets - wave 0
  - **feature** M.RLY-T106 Orchestrator Relay page
    - **story** M.RLY-T107 Relay health page - wave 0
  - **feature** M.RLY-T108 Polish and release 1.1
    - **story** M.RLY-T109 Ship Relay 1.1 - wave 1
- **epic** M.RLY-T110 Machines link through a hub
  - **feature** M.RLY-T111 Spokes survive going offline
    - **story** M.RLY-T112 Offline prototype - wave 2
  - **feature** M.RLY-T113 Hub and spoke config
    - **story** M.RLY-T114 Hub config - wave 3
    - **story** M.RLY-T115 Spoke config - wave 3
  - **feature** M.RLY-T116 Join and leave
    - **story** M.RLY-T117 relay join and leave - wave 4
- **epic** M.RLY-T118 Device identity and security
  - **feature** M.RLY-T119 Operator key custody
    - **story** M.RLY-T120 Operator key backup - wave 0
  - **feature** M.RLY-T121 Revocation
    - **story** M.RLY-T122 relay creds revoke - wave 0
  - **feature** M.RLY-T123 Device credentials
    - **story** M.RLY-T124 Device key - wave 0
    - **story** M.RLY-T125 Enrollment API - wave 1
    - **story** M.RLY-T126 Auth callout - wave 2
  - **feature** M.RLY-T127 Polish and release 2.0
    - **story** M.RLY-T128 Ship Relay 2.0 - wave 3
- **epic** M.RLY-T129 One Orchestrator spans machines
  - **feature** M.RLY-T130 Orchestrator hub seams
    - **story** M.RLY-T131 Seam interfaces - wave 4
    - **story** M.RLY-T132 Local implementations - wave 5
    - **story** M.RLY-T133 Hub settings - wave 6
  - **feature** M.RLY-T134 Hub service
    - **story** M.RLY-T135 Hub service - wave 0
    - **story** M.RLY-T136 Device enrollment pages - wave 1
  - **feature** M.RLY-T137 Joining from a spoke
    - **story** M.RLY-T138 Spoke link supervision - wave 0
    - **story** M.RLY-T139 Hub CLI and chip - wave 1
- **epic** M.RLY-T140 Org presence and terminals
  - **feature** M.RLY-T141 Presence and meters
    - **story** M.RLY-T142 Presence and meters - wave 0
    - **story** M.RLY-T143 Org view across machines - wave 1
  - **feature** M.RLY-T144 Terminal streams
    - **story** M.RLY-T145 Terminal frames over Relay - wave 0
    - **story** M.RLY-T146 Grants by auth callout - wave 1
    - **story** M.RLY-T147 Consent for interact - wave 2
    - **story** M.RLY-T148 Team Wall through the hub - wave 1
- **epic** M.RLY-T149 Tickets and policy across machines
  - **feature** M.RLY-T150 Ticket replica
    - **story** M.RLY-T151 Ticket event stream - wave 0
    - **story** M.RLY-T152 Spoke replica - wave 1
    - **story** M.RLY-T153 Ticket commands - wave 2
    - **story** M.RLY-T154 Tools write to the hub - wave 3
  - **feature** M.RLY-T155 Leases
    - **story** M.RLY-T156 Claim and lease - wave 0
    - **story** M.RLY-T157 Renewal and fencing - wave 1
    - **story** M.RLY-T158 Join-mode next --claim - wave 2
  - **feature** M.RLY-T159 Central policy
    - **story** M.RLY-T160 Central pacing policy - wave 0
    - **story** M.RLY-T161 Allowance split per device - wave 1
    - **story** M.RLY-T162 Opt-in remote dispatch - wave 2
- **epic** M.RLY-T163 The hub is operable
  - **feature** M.RLY-T164 Hub operations
    - **story** M.RLY-T165 Hub deploy - wave 0
    - **story** M.RLY-T166 Backups and restore - wave 1
    - **story** M.RLY-T167 Key rotation and limits - wave 0
    - **story** M.RLY-T168 Skew and chaos - wave 0
  - **feature** M.RLY-T169 Polish and release 3.0
    - **story** M.RLY-T170 Ship Relay 3.0 - wave 1

### MindAttic.Scheduler

- **epic** M.SCHD-T79 Jobs on current paths
  - **feature** M.SCHD-T80 Daemon job runs the current Orchestrator
    - **task** M.SCHD-T22 Point the Orchestrator.Daemon job (jobs.json, tests/install.Tests.ps1, - wave 2
  - **feature** M.SCHD-T81 No C: deploy remains
    - **task** M.SCHD-T77 Scheduler C: cleanup - wave 0
  - **task** M.SCHD-T94 Scheduler follows the move - wave 5
- **epic** M.SCHD-T82 Manifest is the truth
  - **feature** M.SCHD-T83 Requested jobs registered
    - **task** M.SCHD-T45 Register the IdiotProof.AllDayMovers job in jobs.json: every 5 minutes - wave 0
  - **feature** M.SCHD-T84 Azure leftovers retired
    - **task** M.SCHD-T85 Remove Azure leftovers - wave 0
- **epic** M.SCHD-T121 Database copies are reliable
  - **feature** M.SCHD-T122 Database sync proven on main
    - **task** M.SCHD-T90 Fails on main: MindAttic.Scheduler.Core.Tests.DatabaseSyncRunnerTests. - wave 0
    - **task** M.SCHD-T91 Fails on main: MindAttic.Scheduler.Core.Tests.TemporalPairSyncTests.Ve - wave 0
- **epic** M.SCHD-T123 Off-site database copies
  - **feature** M.SCHD-T124 Remote target live
    - **story** M.SCHD-T125 Remote target configured - wave 4
    - **story** M.SCHD-T126 First full sync - wave 5
    - **story** M.SCHD-T127 Nightly sync enabled - wave 6
  - **feature** M.SCHD-T128 Polish and release 1.1
    - **story** M.SCHD-T129 Docs match 1.1 - wave 0
    - **story** M.SCHD-T130 Owner signs off 1.1 - wave 0

### MindAttic.Storage

- **epic** M.MDIA-T31 Local-disk store proven
  - **feature** M.MDIA-T32 DI wiring
    - **task** M.MDIA-T4 NUnit tests for AddMedia DI wiring on the supported local-disk path: A - wave 0
- **epic** M.MDIA-T33 Consumers guided off Azure
  - **feature** M.MDIA-T34 README marks Azure frozen
    - **task** M.MDIA-T10 docs/overview.md: present the local-disk store (AddMedia) as the suppo - wave 0
  - **feature** M.MDIA-T35 Consumer switch note
    - **task** M.MDIA-T36 MIGRATION.md consumer switch - wave 0
- **epic** M.MDIA-T52 One storage package
  - **feature** M.MDIA-T53 Remove the Azure package
    - **story** M.MDIA-T54 Azure project removed - wave 1
  - **feature** M.MDIA-T55 Storage 2.0 polish and release
    - **story** M.MDIA-T56 Storage 2.0.0 released - wave 2

### MindAttic.Telemetry

- **epic** M.TELE-T30 Unity games record telemetry
  - **feature** M.TELE-T31 Plugin refresh
    - **task** M.TELE-T32 Refresh Unity plugin DLL - wave 0
  - **feature** M.TELE-T33 Consumer verification
    - **task** M.TELE-T34 Verify GridGame session - wave 1
    - **task** M.TELE-T36 Telemetry follows the move - wave 5

### MindAttic.Tickets

- **epic** M.TIX-T390 The ticket tree is the only plan
  - **feature** M.TIX-T395 Legacy tables archived and dropped
    - **task** M.TIX-T404 Drop legacy planning tables - wave 1
- **epic** M.TIX-T391 The plan is visible in Desktop
  - **feature** M.TIX-T396 Milestone tree view
    - **task** M.TIX-T188 Clicking an epic filters the Queue/Board views down to just that epic' - wave 1
    - **task** M.TIX-T405 Milestone tree view - wave 0
- **epic** M.TIX-T392 Desktop matches the family
  - **feature** M.TIX-T398 Shared family controls
    - **task** M.TIX-T178 Replace PromptWindow.xaml's custom Window.ShowDialog with an MaModal-h - wave 0
    - **task** M.TIX-T180 Rebuild NewTicketWindow as MaModal content instead of its own Window,  - wave 1
- **epic** M.TIX-T393 Tickets 7.0 released
  - **feature** M.TIX-T401 Polish and release 7.0
    - **task** M.TIX-T385 Tickets C: cleanup - wave 2
  - **feature** M.TIX-T502 Reported defects closed
    - **task** M.TIX-T417 Name the global login in Assign to - wave 0
    - **task** M.TIX-T418 tickets note stdin dash broken - wave 0
    - **task** M.TIX-T419 TicketCliTests.Sync_with_no_ticketed_change_opens_a_closed_chore_ticke - wave 0
    - **task** M.TIX-T421 Tickets Desktop tests fail on main with InvalidCastException (DBNull c - wave 0
- **epic** M.TIX-T524 Tickets 8.0: recoverable, visible, waved
  - **feature** M.TIX-T525 Restore from dump
    - **story** M.TIX-T526 db restore from dump - wave 3
  - **feature** M.TIX-T527 Viewer links and history
    - **story** M.TIX-T528 View shows links and history - wave 0
  - **feature** M.TIX-T531 Build waves from the plan
    - **story** M.TIX-T532 tickets waterfall command - wave 0
    - **story** M.TIX-T535 Spec tree section rendered from the plan - wave 0
  - **feature** M.TIX-T529 Polish and release 8.0
    - **story** M.TIX-T530 Release 8.0 with sign-off - wave 4
  - **feature** M.TIX-T533 Desktop updates live over Relay
    - **story** M.TIX-T534 Desktop hears changes over Relay - wave 4
  - **feature** M.TIX-T536 Every claim names its agent
    - **story** M.TIX-T537 Claims carry an agent identity - wave 0
  - **feature** M.TIX-T538 Every ticket seated when filed
    - **story** M.TIX-T539 Filing names a parent - wave 0

### MindAttic.Vault

- **?** M.VALT-T219 Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ - wave 0
- **?** M.VALT-T220 Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ - wave 0
- **?** M.VALT-T221 Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ - wave 0
- **?** M.VALT-T222 Fails on main: MindAttic.Vault.Desktop.Tests.EqualTabWidthsTests.Enabl - wave 0
- **?** M.VALT-T223 Fails on main: MindAttic.Vault.Desktop.Tests.CredentialsTabTests.Each_ - wave 0
- **?** M.VALT-T224 Fails on main: MindAttic.Vault.Ecosystem.Tests.SettingsFileTests.No_se - wave 0
- **?** M.VALT-T225 Fails on main: MindAttic.Vault.Ecosystem.Tests.CredentialTests.Each_re - wave 0
- **?** M.VALT-T226 Fails on main: MindAttic.Vault.Ecosystem.Tests.CredentialTests.Each_re - wave 0
- **?** M.VALT-T227 Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Saving_e - wave 0
- **?** M.VALT-T228 Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Saving_e - wave 0
- **?** M.VALT-T229 Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Saving_e - wave 0
- **?** M.VALT-T230 Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection - wave 0
- **?** M.VALT-T231 Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Editing_ - wave 0
- **?** M.VALT-T232 Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Editing_ - wave 0
- **?** M.VALT-T233 Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection - wave 0
- **?** M.VALT-T234 Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection - wave 0
- **?** M.VALT-T235 Fails on main: MindAttic.Vault.Ecosystem.Tests.CredentialTests.Each_re - wave 0
- **?** M.VALT-T236 Fails on main: MindAttic.Vault.Ecosystem.Tests.RoundTripTests.Editing_ - wave 0
- **?** M.VALT-T237 Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection - wave 0
- **?** M.VALT-T238 Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection - wave 0
- **?** M.VALT-T239 Fails on main: MindAttic.Vault.Ecosystem.Tests.ConfigurationProjection - wave 0
- **epic** M.VALT-T200 Vault owns every credential
  - **feature** M.VALT-T201 Every major provider cataloged
    - **task** M.VALT-T205 Catalog the top 10 and tier 2 - wave 0
    - **task** M.VALT-T206 Verify catalog cells live - wave 1
  - **feature** M.VALT-T202 Check and diagnose every key
    - **task** M.VALT-T207 Generic probe with overrides - wave 1
    - **task** M.VALT-T208 Plain-words diagnosis - wave 2
    - **task** M.VALT-T209 Balances where providers expose them - wave 2
  - **feature** M.VALT-T203 LLM Health Dashboard
    - **task** M.VALT-T210 Keys and credits screen - wave 3
    - **task** M.VALT-T211 Flag keys outside Vault - wave 4
    - **task** M.VALT-T212 Dashboard docs - wave 5
  - **feature** M.VALT-T204 Vault is the only key source
    - **task** M.VALT-T213 Resolver reads Vault only - wave 0
    - **task** M.VALT-T214 Remove off-Vault machine keys - wave 3
    - **task** M.VALT-T217 Device keys provisioned from Vault - wave 0
- **epic** M.VALT-T129 Vault runs local-only
  - **feature** M.VALT-T131 Local-only Desktop profile
    - **task** M.VALT-T126 Remove Vault.Desktop Azure profile - wave 0
  - **feature** M.VALT-T132 Delete Azure projects
    - **task** M.VALT-T135 Delete Vault.Desktop.Azure projects - wave 1
  - **feature** M.VALT-T133 Overview describes local-only Vault
    - **task** M.VALT-T13 docs/overview.md (the former README) describes the local-only system o - wave 2
    - **task** M.VALT-T156 README pointer to docs wiki - wave 0
  - **feature** M.VALT-T134 BIBLE describes local-only Vault
    - **task** M.VALT-T136 Rewrite BIBLE for local-only Vault - wave 0
- **epic** M.VALT-T161 Vault Desktop 1.0 released
  - **feature** M.VALT-T162 Desktop defects closed
    - **task** M.VALT-T138 Vault.Desktop Credentials tab leaves a file beside the credential file - wave 0
    - **task** M.VALT-T142 EqualTabWidths no longer re-applies when one tab outgrows the rest (Eq - wave 0
  - **feature** M.VALT-T163 Ecosystem checks read real files
    - **task** M.VALT-T143 MindAttic.Vault.Ecosystem.Tests parse settings files with JsonNode.Par - wave 0
  - **feature** M.VALT-T215 Polish and release Desktop 1.0
    - **story** M.VALT-T216 Desktop 1.0 released with sign-off - wave 6
- **epic** M.VALT-T195 Public package
  - **feature** M.VALT-T196 nuget.org release
    - **story** M.VALT-T197 Publish Vault to nuget.org - wave 7
  - **feature** M.VALT-T198 Polish and release
    - **story** M.VALT-T199 Package page and docs current - wave 8

### MindAttic.Web

- **epic** M.WEB-T27 ryandebraal.com shared widgets
  - **feature** M.WEB-T28 Toolbar tooltips
    - **task** M.WEB-T4 ryandebraal.com: replace the toolbar buttons' native title tooltips wi - wave 0
  - **feature** M.WEB-T29 Skill tag tips
    - **task** M.WEB-T13 ryandebraal.com: use the Tag component's tip script. After the next Mi - wave 0
- **epic** M.WEB-T30 Sites shipped on shared widgets
  - **feature** M.WEB-T31 Deploy and verify
    - **task** M.WEB-T32 Deploy four sites - wave 1
- **epic** M.WEB-T61 Every site verified
  - **feature** M.WEB-T62 Resume regression coverage
    - **story** M.WEB-T63 Every theme and profile covered - wave 2
    - **story** M.WEB-T64 Exports covered - wave 2
    - **story** M.WEB-T65 Host allow-list during use - wave 2
  - **feature** M.WEB-T66 Navigation and markup checks
    - **story** M.WEB-T67 Playbook link and anchor checker - wave 2
    - **story** M.WEB-T68 HTML validity and dead links - wave 2
  - **feature** M.WEB-T69 Polish and release
    - **story** M.WEB-T70 Stories graduate and sites ship - wave 3

### MindAttic.Webcam

- **epic** ET-T33 Webcam library compliance
  - **feature** ET-T34 Licence and notices
    - **task** ET-T30 Declare the licence and carry MediaPipe's Apache-2.0 notice - wave 0
  - **feature** ET-T35 Neutral look-away wording
    - **task** ET-T29 Neutral look-away summary - wave 0
- **epic** ET-T42 Gadfly on the library
  - **feature** ET-T43 Performance controls
    - **story** ET-T44 Worker landmarker and fps cap - wave 1
  - **feature** ET-T45 Face signals
    - **story** ET-T46 Blendshapes and iris confidence - wave 1
  - **feature** ET-T47 Gaze quality tools
    - **story** ET-T48 Gaze point and calibration - wave 1
  - **feature** ET-T49 Polish and release 1.1
    - **story** ET-T50 Ship Webcam 1.1.0 - wave 2

### MindPuck.Unity

- **epic** MPU-T11 Unity port frozen
  - **feature** MPU-T12 Installed from the run menu - wave 0
  - **feature** MPU-T13 Marked frozen for MindPuck.Web
    - **task** MPU-T14 Unity freeze notice - wave 0

### MindPuck.Unreal

- **epic** MIN-T9 Unreal port frozen
  - **feature** MIN-T10 Installed from the run menu - wave 0
  - **feature** MIN-T11 Marked frozen for MindPuck.Web
    - **task** MIN-T12 Unreal freeze notice - wave 0

### MindPuck.Web

- **epic** MP-T11 Real-eye play on the web
  - **feature** MP-T12 Pre-signoff smoke
    - **task** MP-T14 Fake-camera smoke of /play/ - wave 0
  - **feature** MP-T13 Owner real-eye check
    - **task** MP-T15 Real-eye check guide - wave 1

### Mods.Cyberpunk2077.ShootDodge

- **epic** C2SD-T79 Nexus release
  - **feature** C2SD-T80 Nexus page current
    - **task** C2SD-T82 Finalize page text - wave 0
    - **task** C2SD-T83 Page screenshots - wave 0
  - **feature** C2SD-T81 Nexus publish
    - **task** C2SD-T84 Publish to Nexus - wave 1

### Mods.Cyberpunk2077.WebSlinger

- **epic** C2WS-T52 Wall traversal works as described
  - **feature** C2WS-T53 Head-on wall latch
    - **task** C2WS-T27 Head-on wall latch bug - wave 0
- **epic** C2WS-T54 Nexus release
  - **feature** C2WS-T55 Nexus page
    - **task** C2WS-T57 Write NEXUS_PAGE.md - wave 0
    - **task** C2WS-T58 Nexus page images - wave 0
  - **feature** C2WS-T56 Nexus publish
    - **task** C2WS-T59 Publish to Nexus - wave 1
- **epic** C2WS-T77 Spider-Man 2 move set
  - **feature** C2WS-T70 Advanced swing moves
    - **story** C2WS-T71 Web zip - wave 2
    - **story** C2WS-T72 Dive into swing - wave 2
    - **story** C2WS-T73 Web wings - wave 2
    - **story** C2WS-T74 Corner whip - wave 2
  - **feature** C2WS-T75 2.0 polish and release
    - **story** C2WS-T76 2.0.0 on Nexus - wave 3

### Mods.GTFO.CrashTestDummies

- **epic** G.CTD-T55 Thunderstore listing current
  - **feature** G.CTD-T54 Docs send players to the listing
    - **task** G.CTD-T56 README install from listing - wave 0

### Mods.GTFO.EZ

- **epic** G.EZ-T150 v22 Thunderstore release
  - **feature** G.EZ-T151 Release docs and publish
    - **task** G.EZ-T135 GTFO.EZ README update - wave 0
    - **task** G.EZ-T143 Family v22 on Thunderstore - wave 1

### Mods.GTFO.EZ.AbsurdItems

- **epic** GAI-T46 v22 release readiness
  - **feature** GAI-T47 Docs and compatibility rule
    - **task** GAI-T33 Compatibility rule documented - wave 0
    - **task** GAI-T48 README matches v22 - wave 0

### Mods.GTFO.EZ.AbsurdMoves

- **epic** GAM-T73 v22 release readiness
  - **feature** GAM-T74 Docs describe v22
    - **task** GAM-T75 README matches v22 - wave 0

### Mods.GTFO.EZ.AbsurdWeapons

- **epic** G.AWPN-T242 Bots use beam weapons
  - **feature** G.AWPN-T243 Host-driven beam firing
    - **task** G.AWPN-T216 Bots fire beam weapons - wave 0
- **epic** G.AWPN-T244 Thunderstore release
  - **feature** G.AWPN-T245 README and publish
    - **task** G.AWPN-T246 Ship bot beam fix - wave 2
    - **task** G.AWPN-T247 README matches live listing - wave 0

### Mods.GTFO.EZ.Shared

- **epic** GES-T18 Consumed shared source
  - **feature** GES-T19 Consumers pinned and documented
    - **task** GES-T20 Pin consumers to Shared HEAD - wave 0
    - **task** GES-T21 Cut CHANGELOG 22.0.0 - wave 0

### Mods.GTFO.SkipDrop

- **epic** G.SD-T28 Thunderstore listing current
  - **feature** G.SD-T29 Docs send players to the listing
    - **task** G.SD-T30 README install from listing - wave 0

### Mods.MechWarrior5.SaveEditor

- **epic** M5SE-T166 NexusMods 7.0.0 release
  - **feature** M5SE-T167 Quarantine clearance
    - **task** M5SE-T172 Quarantine letter for 7.0.0 - wave 0
  - **feature** M5SE-T168 7.0.0 on both pages
    - **task** M5SE-T173 Publish 7.0.0 to Nexus - wave 1
    - **task** M5SE-T174 Verify both Nexus pages - wave 2
  - **feature** M5SE-T211 Runs from the standard install
    - **task** M5SE-T163 MW5 SaveEditor on R: - wave 0
    - **task** M5SE-T164 MW5 SaveEditor C: cleanup - wave 1
- **epic** M5SE-T169 Edited saves proven in game
  - **feature** M5SE-T170 Clans saves in game
    - **task** M5SE-T175 Clans Pilots edits in game - wave 0
    - **task** M5SE-T77 Check edited mission saves in game - wave 0
  - **feature** M5SE-T171 Mercenaries saves in game
    - **task** M5SE-T176 Mercenaries edited save in game - wave 0
- **epic** M5SE-T206 Clans plays modded
  - **feature** M5SE-T177 Clans mod reading and add-on packs
    - **story** M5SE-T158 Clans mod reader - wave 3
    - **story** M5SE-T160 Clans add-on packs - wave 4
  - **feature** M5SE-T207 8.0.0 polish and release
    - **story** M5SE-T208 Docs for Clans mod support - wave 5
    - **story** M5SE-T209 Release 8.0.0 - wave 6
    - **story** M5SE-T210 Modded Clans save signoff - wave 7

### Mods.RogueTrader.Brevity

- **epic** RTB-T277 Nexus page refresh
  - **feature** RTB-T278 Before/after screenshots
    - **task** RTB-T255 Retake 3.0.0 screenshots - wave 0
  - **feature** RTB-T279 Live page images
    - **task** RTB-T280 Swap Nexus page images - wave 1
- **epic** RTB-T292 Dialogue tools in the standard install
  - **feature** RTB-T293 Tool deploy
    - **task** RTB-T276 Brevity tools on R: - wave 0

### Mods.RogueTrader.Overwatch

- **epic** RTO-T125 Abilities behave as described
  - **feature** RTO-T126 Sniper rifle activation
    - **task** RTO-T106 Sniper rifle activation bug - wave 0
  - **feature** RTO-T127 Cone outline look
    - **task** RTO-T107 Cone outline look - wave 0
- **epic** RTO-T128 Hunker Down
  - **feature** RTO-T129 Hunker Down ability
    - **story** RTO-T110 Hunker Down
      - **task** RTO-T119 Hunker Down ability - wave 0
      - **task** RTO-T120 Cover HP regen - wave 1
      - **task** RTO-T121 Hunker Deflection buff - wave 2
  - **feature** RTO-T130 Hunker Down text and docs
    - **task** RTO-T133 Hunker Down localization - wave 1
- **epic** RTO-T131 Nexus 7.0.0 release
  - **feature** RTO-T132 Release 7.0.0
    - **task** RTO-T134 Bump and release 7.0.0 - wave 3
    - **task** RTO-T137 Rogue Trader header art - wave 0

### Mods.RogueTrader.Shared

- **epic** RTS-T16 Shared 1.0.0 baseline
  - **feature** RTS-T17 Consumer build check
    - **task** RTS-T19 Verify consumers and tag v1.0.0 - wave 1
  - **feature** RTS-T18 Docs name the current repos
    - **task** RTS-T20 README repo names - wave 0

### OpenCredentials

- **epic** OC-T55 Local SQL database
  - **feature** OC-T57 Local database default
    - **task** OC-T20 docs/overview.md (the former README) and docs/BIBLE.md say the databas - wave 1
    - **task** OC-T52 Settings.DefaultConnectionString (v2/Shared/Settings.cs) still targets - wave 0
  - **feature** OC-T58 Deployed end-to-end run
    - **task** OC-T62 Verify local end-to-end run - wave 1
  - **feature** OC-T66 No third-party leak data in the repo
    - **task** OC-T64 Committed screenshots name real third-party repos that are leaking sec - wave 0
- **epic** OC-T56 Scanner promises proven
  - **feature** OC-T59 Non-retention and scan pass
    - **task** OC-T3 NUnit tests for Scraper.ScanContent and Scraper.Fingerprint (v2/Cli/Sc - wave 0
    - **task** OC-T4 NUnit tests for the Scraper.RunAsync scan pass (v2/Cli/Scraper.cs) usi - wave 1
  - **feature** OC-T60 Persistence and concurrency
    - **task** OC-T7 NUnit tests for the Db persistence facade (v2/Shared/Db.cs) over an is - wave 0
  - **feature** OC-T61 Disclosure and remediation
    - **task** OC-T5 NUnit tests for Scraper notify-pass selection and remediation recheck  - wave 0
    - **task** OC-T6 NUnit tests for GitHubClient HTTP handling (v2/Shared/GitHubClient.cs) - wave 0
    - **task** OC-T8 NUnit tests for NoticeService template rendering and issue path (v2/Sh - wave 0
  - **feature** OC-T67 Polish and release 1.0
    - **task** OC-T68 Docs match the verified 1.0 - wave 2
    - **task** OC-T69 Owner sign-off: scan and review - wave 3

### ProcessLogger

- **epic** PL-T45 Lean operational log
  - **feature** PL-T47 Quiet log levels
    - **task** PL-T28 The logger's MindAttic.Log database grows ~1.7 GB a day: C:\Users\ryan - wave 0
  - **feature** PL-T48 Viewer logs to MindAttic.Log
    - **task** PL-T9 ProcessLogger.Frontend writes %TEMP%\processlogger-debug.log instead o - wave 0
- **epic** PL-T46 Proven and installed on R:
  - **feature** PL-T49 Watcher edge cases proven
    - **task** PL-T7 NUnit tests for ProcessWatcherService gaps (with FakeCaptureSource): E - wave 0
  - **feature** PL-T50 R:-only deploy
    - **task** PL-T44 ProcessLogger C: cleanup - wave 0
  - **feature** PL-T51 Polish and release 1.0
    - **task** PL-T52 README limitations true - wave 1

### Prose

- **epic** PRS-T1272 Prose runs locally on the shared platform
  - **feature** PRS-T1276 Runs with no cloud dependency
    - **task** PRS-T1136 Prose: remove Azure leftovers: delete .github/workflows/azure-deploy.y - wave 0
    - **task** PRS-T1286 README and docs on LocalDB - wave 1
    - **task** PRS-T1408 Audio on local disk via Storage - wave 0
  - **feature** PRS-T1277 Installs from the shared run menu
    - **task** PRS-T1133 Prose: add .agent/publish.json and .agent/run.json so the shared run m - wave 0
    - **task** PRS-T1134 Prose: apps find sibling exes relative to their own folder; retire the - wave 1
    - **task** PRS-T1174 Prose C: cleanup - wave 2
  - **feature** PRS-T1406 Uses the platform's shared services
    - **task** PRS-T1405 LLM calls through Legion - wave 2
    - **task** PRS-T1407 Logging through MindAttic.Log - wave 2
    - **task** PRS-T1410 Speech and video through Legion - wave 13
    - **story** PRS-T1411 GLMZ wiki uses the shared wiki engine - wave 1
- **epic** PRS-T1273 Every Season 1 book fully catalogued
  - **feature** PRS-T1279 Every book's contributions recorded
    - **story** PRS-T1137 REN - wave 0
    - **story** PRS-T1138 PXL - wave 0
    - **story** PRS-T1139 MxG - wave 0
    - **story** PRS-T1140 CxC - wave 0
    - **story** PRS-T1141 CYB3 - wave 0
    - **story** PRS-T1142 CYB2 - wave 0
    - **story** PRS-T1143 SRZR - wave 0
    - **story** PRS-T1144 TWD - wave 0
    - **story** PRS-T1145 TWU - wave 0
    - **story** PRS-T1146 SPRW - wave 0
    - **story** PRS-T1147 NxR - wave 0
    - **story** PRS-T1148 TEST - wave 0
    - **story** PRS-T1149 TLC - wave 0
    - **story** PRS-T1150 ATTE - wave 0
    - **story** PRS-T1151 CRIT - wave 0
    - **story** PRS-T1152 RTR - wave 0
    - **story** PRS-T1153 UNDR - wave 0
    - **story** PRS-T1154 FNRS - wave 0
    - **story** PRS-T1155 BTL
      - **task** PRS-T1263 BTL contributions campaign, beats 9-16 of Between the Lines (slug betw - wave 0
      - **task** PRS-T1264 BTL contributions campaign, beats 17-24 of Between the Lines (slug bet - wave 0
    - **story** PRS-T1156 ICFI
      - **task** PRS-T1266 ICFI chapters 4-5 - wave 0
      - **task** PRS-T1267 ICFI chapters 6-7 - wave 0
      - **task** PRS-T1268 ICFI chapters 8-9 - wave 0
      - **task** PRS-T1269 ICFI chapters 10-11 - wave 0
      - **task** PRS-T1270 ICFI chapter 12 - wave 0
    - **task** PRS-T1167 CYB1 (Pieces): F3 mostly passes but F1 is open (Copper, Fenris unverif - wave 0
    - **story** PRS-T1210 Do the IxS (Iron & Silk) contributions campaign: entity/pronoun taggin
      - **task** PRS-T1215 IxS contributions IxS unit 1 - wave 0
      - **task** PRS-T1216 IxS contributions IxS unit 2 - wave 1
      - **task** PRS-T1217 IxS contributions IxS unit 3 - wave 2
      - **task** PRS-T1218 IxS contributions IxS unit 4 - wave 3
      - **task** PRS-T1219 IxS contributions IxS unit 5 - wave 4
      - **task** PRS-T1220 IxS contributions IxS unit 6 - wave 5
      - **task** PRS-T1221 IxS contributions IxS unit 7 - wave 6
      - **task** PRS-T1222 IxS contributions IxS unit 8 - wave 7
      - **task** PRS-T1223 IxS contributions IxS unit 9 - wave 8
      - **task** PRS-T1224 IxS contributions IxS unit 10 - wave 9
      - **task** PRS-T1225 IxS contributions IxS unit 11 - wave 10
      - **task** PRS-T1226 IxS contributions IxS unit 12 - wave 11
      - **task** PRS-T1227 IxS contributions IxS unit 13 - wave 12
      - **task** PRS-T1228 IxS contributions IxS unit 14 - wave 13
    - **task** PRS-T911 Living-world vignettes (PRS-T864): the books not covered by a per-book - wave 0
  - **feature** PRS-T1281 Entity tags trustworthy
    - **task** PRS-T1168 GLMZ entity-tag backfill - wave 0
    - **task** PRS-T1186 Vultures at the Door (VATD): 36 beats have a stale Description after t - wave 0
    - **task** PRS-T1260 Entity auto-tagger false positives on common-word aliases: 'Five' (in  - wave 0
    - **task** PRS-T1261 Ezra Vance pronoun conflict in Standing Contract: the character record - wave 0
- **epic** PRS-T1274 Season 1 canon consistent
  - **feature** PRS-T1282 Approved weaves applied
    - **task** PRS-T1111 GLMZ Biomass canon check - wave 0
    - **task** PRS-T1113 Waste-dump canon entry - wave 1
    - **task** PRS-T1117 Transport canon gaps - wave 0
    - **story** PRS-T1188 Weave approved (owner, 2026-11-26: 'approve all of it and weave'): app
      - **task** PRS-T1189 Finish the approved weave (PRS-T1188 remainder): (1) biomass-weave.md  - wave 0
  - **feature** PRS-T1283 Canon errors corrected
    - **task** PRS-T1125 GLMZ no longer SpaceGod - wave 1
    - **task** PRS-T1185 LUKE transfiguration beat 12cc303e has a stray 'Wait, actually -' in i - wave 0
    - **task** PRS-T983 GLMZ doc AI + Null Crow - wave 0
- **epic** PRS-T1275 Season 1 pressed and published
  - **feature** PRS-T1284 Every book re-read and exported
    - **story** PRS-T77 Final honest re-read sweep: every finished book whose beats were un-re
      - **task** PRS-T1085 Read and fix books 1-8 - wave 14
      - **task** PRS-T1086 Read and fix books 9-16 - wave 14
      - **task** PRS-T1087 Read and fix books 17-23 - wave 14
    - **task** PRS-T792 Owner signoff: read the pressed Season 1 books on the GLMZ wiki and de - wave 16
  - **feature** PRS-T1285 Wiki in step with Season 1
    - **task** PRS-T1287 Full wiki sync from local Hub - wave 15
  - **feature** PRS-T1409 Kindle operator handles KDP pages
    - **task** PRS-T1059 KDP check_checkbox misses React boxes - wave 0
    - **task** PRS-T1065 get_page_status misses KDP popovers - wave 0
- **epic** PRS-T1373 GLMZ beyond Season 1
  - **feature** PRS-T1374 New lore pillars
    - **story** PRS-T1375 Schism passages - wave 17
    - **story** PRS-T1376 Bestiary overhaul - wave 17
    - **story** PRS-T1377 KTFOW background woven in - wave 17
  - **feature** PRS-T1378 Canon-wide sweeps
    - **story** PRS-T1379 Terminology sweeps - wave 17
    - **story** PRS-T1380 Book-report pass - wave 17
  - **feature** PRS-T1381 Non-canon GLMZ collections
    - **story** PRS-T1382 Collections through the factory - wave 17
- **epic** PRS-T1388 Games served by the conduit
  - **feature** PRS-T1389 Game-text kinds for consumers
    - **story** PRS-T1390 Requested game-text kinds - wave 17
  - **feature** PRS-T1399 Prose 2.0 polish and release
    - **story** PRS-T1400 Prose 2.0 docs current - wave 18
    - **story** PRS-T1401 Owner sign-off 2.0 - wave 18
- **epic** PRS-T1383 Other universes pressed
  - **feature** PRS-T1384 Universe campaigns
    - **story** PRS-T1385 SCRY campaign - wave 19
    - **story** PRS-T1386 GOSPEL campaign - wave 19
    - **story** PRS-T1387 NONFICTION campaign - wave 19
- **epic** PRS-T1394 Every pressed universe published and readable
  - **feature** PRS-T1391 Multi-universe wikis
    - **story** PRS-T1392 Sync a second universe wiki - wave 19
    - **story** PRS-T1393 Clear the reconciliation backlog - wave 19
  - **feature** PRS-T1395 Editions easy to find and read
    - **story** PRS-T1397 Export folder layout - wave 19
    - **story** PRS-T1398 Exports on the web - wave 19
  - **feature** PRS-T1402 Prose 3.0 polish and release
    - **story** PRS-T1396 Quiet Hub - wave 20
    - **story** PRS-T1403 Prose 3.0 docs current - wave 20
    - **story** PRS-T1404 Owner sign-off 3.0 - wave 20

### RusNet

- **epic** RN-T22 R: cutover
  - **feature** RN-T23 Shared run menu on R:
    - **task** RN-T20 RusNet on shared run menu - wave 1
  - **feature** RN-T24 No C: copy left
    - **task** RN-T21 RusNet C: cleanup - wave 2

### SpaceGod.Unreal

- **epic** US-T942 Live Sol sandbox: inhabit anything
  - **feature** US-T943 Final gate: tests then tour film
    - **task** US-T946 Film the tour lossless - wave 0
- **epic** US-T891 Ships as a normal game
  - **feature** US-T896 Frame budget in a fight
    - **task** US-T897 Measure carrier fight frame time - wave 0
    - **task** US-T898 Fix worst fight frame cost - wave 1
  - **feature** US-T1005 Plays as a normal game
    - **task** US-T1003 Packaged builds: kit meshes (USC, Star Sparrow) allow CPU access so na - wave 0
    - **task** US-T993 Redeploy and verify SpaceGod plays as a normal game: loading screen, s - wave 0
  - **feature** US-T1086 Art imports through the shared pipeline
    - **story** US-T1087 Imports art through AssetForge's mesh normalisation - wave 1
- **epic** US-T893 Both scales
  - **feature** US-T1004 Every loop role at both scales
    - **task** US-T941 Find and fix the stale-index cs::List that throws roles.exception 'ind - wave 0
- **epic** US-T1006 Co-op loop
  - **feature** US-T1007 Fly this together
    - **story** US-T1008 Shared Fly-this fight - wave 2
    - **story** US-T1009 Inhabit anything in co-op - wave 3
    - **story** US-T1010 Rewind in a shared fight - wave 2
  - **feature** US-T1011 Packaged co-op
    - **story** US-T1012 Shipping co-op smoke - wave 2
  - **feature** US-T1013 1.1 polish and release
    - **story** US-T1014 1.1 sign-off - wave 4
- **epic** US-T1015 The finished game
  - **feature** US-T1016 Frontier rewards
    - **story** US-T1017 Relic salvage and rare goods - wave 5
  - **feature** US-T1018 Rewind keeps more fights
    - **story** US-T1019 Replaced fights kept - wave 5
  - **feature** US-T1020 Sky-threat spec current
    - **task** US-T994 Manalith debris: continuous tail, not rock chunks (mirrors GG-T2190) - wave 5
    - **task** US-T998 Somnolith rename in spec - wave 5
  - **feature** US-T1021 1.2 polish and release
    - **story** US-T1022 Finished-game sign-off - wave 6

### TaxRateCollector

- **epic** TRC-T101 Runs locally like every app
  - **feature** TRC-T105 Localhost SQL database
    - **task** TRC-T114 Remove Azure leftovers - wave 1
    - **task** TRC-T58 Dev connection string - wave 0
    - **task** TRC-T59 LocalDB data move - wave 1
    - **task** TRC-T60 Docs update - wave 2
  - **feature** TRC-T106 Run-menu deploy on R: - wave 0
- **epic** TRC-T102 Data and scraper correctness
  - **feature** TRC-T107 Full jurisdiction corpus
    - **task** TRC-T115 Import and count the corpus - wave 2
  - **feature** TRC-T108 Every state scraper correct
    - **task** TRC-T97 Bughunt the state alcohol scrapers TRC-T95 left unread: Indiana, Iowa, - wave 0
  - **feature** TRC-T109 Excise in exports
    - **task** TRC-T116 Excise rows in exports - wave 0
  - **feature** TRC-T113 Polish and release 1.0
    - **task** TRC-T117 Glossary Wayback truth - wave 0
    - **task** TRC-T118 Retire TODO.md - wave 0
    - **story** TRC-T212 1.0 release sign-off - wave 3
- **epic** TRC-T103 Data pipeline proven by tests
  - **feature** TRC-T110 Importer tests
    - **task** TRC-T3 NUnit tests for CensusJurisdictionImportService (Infrastructure/Servic - wave 0
    - **task** TRC-T4 NUnit tests for ZipImportService (Infrastructure/Services/ZipImportSer - wave 0
    - **task** TRC-T5 NUnit tests for SstTaxonomyImportService.WriteCategoriesAsync and Impo - wave 0
  - **feature** TRC-T111 Background service tests
    - **task** TRC-T6 NUnit tests for the scrape background services ScrapeWorkerService and - wave 0
    - **task** TRC-T7 NUnit tests for the Worker project ScrapeJobWorker and MonthlySchedule - wave 0
  - **feature** TRC-T112 Seeder and Blazor service tests
    - **task** TRC-T8 NUnit tests for DemoSubscriberSeeder (Infrastructure/Seeding/DemoSubsc - wave 0
    - **task** TRC-T9 NUnit tests for Blazor services ViewAsService and EfCoreSink (TaxRateC - wave 0
- **epic** TRC-T187 Coverage expansion
  - **feature** TRC-T188 SST member states
    - **story** TRC-T189 Shared SST scraper - wave 4
  - **feature** TRC-T190 Non-SST states
    - **story** TRC-T191 Non-SST state rates - wave 4
    - **story** TRC-T192 Home-rule local rates - wave 5
  - **feature** TRC-T193 Jurisdiction validation
    - **story** TRC-T194 USPS batch validation - wave 4
- **epic** TRC-T195 Evidence hardening
  - **feature** TRC-T196 Archive fallback
    - **story** TRC-T197 Wayback evidence capture - wave 4
  - **feature** TRC-T198 Value cross-check
    - **story** TRC-T199 PDF OCR cross-check - wave 4
  - **feature** TRC-T208 2.0 polish and release
    - **story** TRC-T209 2.0 release sign-off - wave 6
- **epic** TRC-T200 Public integration surface
  - **feature** TRC-T201 Rates API
    - **story** TRC-T202 Rates endpoint - wave 7
  - **feature** TRC-T203 Change notifications
    - **story** TRC-T204 Rate-change webhooks - wave 8
- **epic** TRC-T205 Subscriber self-service
  - **feature** TRC-T206 Subscription management
    - **story** TRC-T207 Manage subscription - wave 8
  - **feature** TRC-T213 One sign-in
    - **story** TRC-T214 Sign in with the shared auth - wave 7
  - **feature** TRC-T210 3.0 polish and release
    - **story** TRC-T211 3.0 release sign-off - wave 9

### ThinkTank

- **epic** TT-T82 Runs locally on the platform
  - **feature** TT-T84 Cloud-free codebase
    - **task** TT-T80 Remove Azure leftovers after the 2026-11-26 decommission (MAT-T297): . - wave 0
  - **feature** TT-T85 Installed like every app - wave 0
  - **feature** TT-T86 On the current Legion
    - **task** TT-T89 Bump to Legion 28 - wave 0
  - **feature** TT-T87 Docs describe the local app
    - **task** TT-T16 docs/overview.md (the former README, now a generated wiki pointer per  - wave 3
- **epic** TT-T83 Observable and proven core
  - **feature** TT-T17 Logs through MindAttic.Log
    - **task** TT-T62 Log setup - wave 0
    - **task** TT-T63 Log events - wave 1
    - **task** TT-T64 Unhandled exceptions and tests - wave 2
  - **feature** TT-T88 Core call path proven
    - **task** TT-T3 NUnit tests for ThinkTankService.CallProvider dispatch and auth resolu - wave 0
    - **task** TT-T4 NUnit tests for ThinkTankService prompt building (private BuildPrompt/ - wave 0
    - **task** TT-T8 NUnit tests for VotingService.VoteAsync and MapToVoterProfilesWithPsyc - wave 0
- **epic** TT-T127 Live debates
  - **feature** TT-T128 Streamed replies
    - **story** TT-T129 Streamed participant replies - wave 4
  - **feature** TT-T130 Server-side debate runner
    - **story** TT-T131 Debates survive refresh - wave 5
  - **feature** TT-T132 Cost and progress
    - **story** TT-T134 Debate cost and progress - wave 4
- **epic** TT-T135 Verdicts and personas
  - **feature** TT-T136 Debate verdicts
    - **story** TT-T137 Closing verdict card - wave 4
    - **story** TT-T138 Auto-vote every N rounds - wave 4
  - **feature** TT-T139 Persona cards
    - **story** TT-T140 Seat persona cards - wave 4
- **epic** TT-T141 First run
  - **feature** TT-T142 Starter debates
    - **story** TT-T143 Landing page and starters - wave 4
  - **feature** TT-T144 Polish and release 2.0
    - **story** TT-T145 ThinkTank 2.0 release - wave 4
- **epic** TT-T146 One accessible UI
  - **feature** TT-T147 Shared components UI
    - **story** TT-T148 UI on shared components - wave 5
  - **feature** TT-T149 Accessibility and phone layout
    - **story** TT-T150 Keyboard and phone ready - wave 5
- **epic** TT-T151 Debates kept, every model seatable
  - **feature** TT-T152 Export, search and archive
    - **story** TT-T153 Export, search, archive debates - wave 5
  - **feature** TT-T154 More providers
    - **story** TT-T155 Every Legion provider seatable - wave 5
  - **feature** TT-T156 Long-debate performance
    - **story** TT-T157 Smooth long debates - wave 5
- **epic** TT-T158 Maintainable core
  - **feature** TT-T159 Tested round loop
    - **story** TT-T160 Round loop under tests - wave 6
  - **feature** TT-T161 End-to-end tests
    - **story** TT-T162 Spend-free end-to-end tests - wave 5
  - **feature** TT-T163 Polish and release 3.0
    - **story** TT-T164 ThinkTank 3.0 release - wave 5

### TownWalker

- **epic** GGC-T42 Six-demo lab
  - **feature** GGC-T44 Loop health
    - **task** GGC-T48 Six-demo labcheck pass - wave 0
  - **feature** GGC-T45 Core loop correctness
    - **task** GGC-T4 NUnit tests for LabSession edge cases (Assets/Lab/Core/Town.cs): Scan  - wave 0
- **epic** GGC-T43 Direction and delivery
  - **feature** GGC-T46 Installed Windows players
    - **task** GGC-T41 TownWalker on R: - wave 7
  - **feature** GGC-T47 Traversal comparison
    - **task** GGC-T49 Write docs/COMPARISON.md - wave 1
  - **task** GGC-T52 TownWalker follows the move - wave 5
- **epic** GGC-T80 Fuel and stranding
  - **feature** GGC-T81 Fuel economy
    - **story** GGC-T82 Fuel drives the choice - wave 2
    - **story** GGC-T83 Haul refills the tank - wave 2
  - **feature** GGC-T84 Stranding and recovery
    - **story** GGC-T85 Stranded town - wave 3
- **epic** GGC-T86 The chosen traversal
  - **feature** GGC-T87 Iso expanse with route overview
    - **story** GGC-T88 Iso as the main view - wave 2
    - **story** GGC-T89 Route map overview - wave 2
  - **feature** GGC-T90 Town hub
    - **story** GGC-T91 Hub between expeditions - wave 3
  - **feature** GGC-T92 Polish and release 1.0
    - **story** GGC-T93 CC0 asset pass - wave 4
    - **story** GGC-T94 Release and sign-off - wave 4

### Tutor

- **epic** TUT-T157 Runs locally on the platform
  - **feature** TUT-T162 Local data store
    - **task** TUT-T137 Remove Azure leftovers after the 2026-11-26 decommission (MAT-T297): a - wave 0
  - **feature** TUT-T163 Installed like every app
    - **task** TUT-T138 Tutor on R: - wave 0
  - **feature** TUT-T164 Docs describe the local app
    - **task** TUT-T185 BIBLE local-only update - wave 0
    - **task** TUT-T21 docs/overview.md (the former README; README.md is a wiki pointer since - wave 0
  - **feature** TUT-T173 Keys and failover from the platform
    - **task** TUT-T301 Keys from Vault, failover in Legion - wave 2
- **epic** TUT-T158 Every screen trustworthy
  - **feature** TUT-T165 Admin actions authorized and honest
    - **task** TUT-T146 Users.razor's mutating handlers (SaveUser, DeactivateUser, etc.) call  - wave 0
    - **task** TUT-T147 Library.razor's ToggleAsync/RemoveAsync (lines 228-242) discard the bo - wave 0
    - **task** TUT-T148 Library.razor's AsAdminAsync (lines 146-158) only catches Unauthorized - wave 0
  - **feature** TUT-T166 Learner screens never hang
    - **task** TUT-T145 FinalExamTab.StartExam (Tutor.Shared/Components/FinalExamTab.razor:223 - wave 0
  - **feature** TUT-T167 Shared state safe
    - **task** TUT-T141 UserProgressService (Tutor.Core/Services/UserProgressService.cs:17) is - wave 0
    - **task** TUT-T142 ConceptMapCollectionService (Tutor.Core/Services/ConceptMapCollectionS - wave 0
    - **task** TUT-T143 CourseConceptMapService.MergedMapsDirectory (Tutor.Core/Services/Cours - wave 0
    - **task** TUT-T149 VectorStoreService.SaveChunksAsync (Tutor.Ingestion/Storage/VectorStor - wave 0
    - **task** TUT-T150 BlazorSecurePreferences.Remove and CliSecurePreferences.Remove use a b - wave 0
  - **feature** TUT-T168 Failures surface
    - **task** TUT-T139 LlmServiceRouter.GetCurrentService (Tutor.Core/Services/LlmServiceRout - wave 0
    - **task** TUT-T140 Logs through MindAttic.Log - wave 0
    - **task** TUT-T151 CourseBuildPipeline (Tutor.Cli/Pipeline/CourseBuildPipeline.cs:149-162 - wave 0
- **epic** TUT-T159 Per-user learning state
  - **feature** TUT-T169 Per-user progress and quiz
    - **task** TUT-T177 Progress keyed by signed-in user - wave 0
    - **task** TUT-T178 Quiz user from AuthenticationState - wave 0
    - **task** TUT-T179 Certificate from own progress - wave 1
  - **feature** TUT-T170 Per-user session state
    - **task** TUT-T144 AppUiState (Tutor.Core/Services/AppUiState.cs) is registered AddSingle - wave 0
    - **task** TUT-T180 Lesson state and course per user - wave 0
- **epic** TUT-T160 In-app course building
  - **feature** TUT-T171 Web document upload
    - **task** TUT-T181 Register parsers in Blazor host - wave 0
    - **task** TUT-T182 Upload a document as a resource - wave 1
  - **feature** TUT-T172 Watch and control builds
    - **task** TUT-T183 Show build stage progress - wave 0
    - **task** TUT-T184 Cancel and retry a build - wave 1
- **epic** TUT-T161 Engine proven by tests
  - **feature** TUT-T174 Queue behaviour proven
    - **task** TUT-T67 Queue state tests - wave 0
    - **task** TUT-T74 Queue service tests - wave 0
  - **feature** TUT-T175 Learner records proven
    - **task** TUT-T72 UserProgressService tests - wave 0
    - **task** TUT-T73 CertificateService tests - wave 0
  - **feature** TUT-T176 Bundles refuse path escapes
    - **task** TUT-T78 CoursePackage tests - wave 0
  - **feature** TUT-T191 Suite green on main
    - **task** TUT-T188 Fails on main: Tutor.Tests.Lamp.TutorSettingTests.EverySettingHasItsOw - wave 0
- **epic** TUT-T234 Learner home and progress
  - **feature** TUT-T235 Home and catalogue
    - **story** TUT-T236 Continue where I left off - wave 2
    - **story** TUT-T237 Course catalogue and first run - wave 2
  - **feature** TUT-T238 Visible progress
    - **story** TUT-T239 Lesson tree with locks and marks - wave 2
    - **story** TUT-T240 Mastery on the graph and a progress page - wave 2
  - **feature** TUT-T241 Review and habit
    - **story** TUT-T242 Due-today review quiz - wave 2
    - **story** TUT-T243 Day streak - wave 2
- **epic** TUT-T244 Better lessons and quizzes
  - **feature** TUT-T245 Responsive chat
    - **story** TUT-T246 Streaming replies - wave 2
    - **story** TUT-T247 Chat survives tab changes - wave 2
  - **feature** TUT-T248 Quiz integrity
    - **story** TUT-T249 Varied exam attempts - wave 2
    - **story** TUT-T250 Grading that resists tricks - wave 2
    - **story** TUT-T251 Abandon a quiz - wave 2
- **epic** TUT-T252 Certificates and sharing
  - **feature** TUT-T253 Certificates
    - **story** TUT-T254 Printable certificate - wave 2
    - **story** TUT-T255 Verifiable certificate - wave 2
    - **story** TUT-T256 My certificates - wave 2
  - **feature** TUT-T257 Bringing people in
    - **story** TUT-T258 Email invitations - wave 2
    - **story** TUT-T259 Export a browser-built course - wave 2
  - **feature** TUT-T295 Tutor 2.0 polish and release
    - **story** TUT-T296 Fit and finish for 2.0 - wave 2
    - **story** TUT-T297 Docs current and owner sign-off for 2.0 - wave 2
- **epic** TUT-T260 Usable on any device
  - **feature** TUT-T261 Layout and accessibility
    - **story** TUT-T262 Phone layout - wave 3
    - **story** TUT-T263 Keyboard-only learning flow - wave 3
    - **story** TUT-T264 Friendly not-found page - wave 3
  - **feature** TUT-T265 Personal settings
    - **story** TUT-T266 Per-user theme without a flash - wave 3
    - **story** TUT-T267 Per-user display name and avatar - wave 3
- **epic** TUT-T268 Maintainable engine
  - **feature** TUT-T269 Lean, focused codebase
    - **story** TUT-T270 Split the giant components - wave 3
    - **story** TUT-T271 Retire legacy engine parts - wave 3
  - **feature** TUT-T272 UI test coverage
    - **story** TUT-T273 Component tests for the learning flow - wave 3
    - **story** TUT-T274 Browser tests on a seeded local site - wave 3
  - **feature** TUT-T275 Cost and speed
    - **story** TUT-T276 LLM usage page - wave 3
    - **story** TUT-T277 Faster pages - wave 3
  - **feature** TUT-T298 Tutor 3.0 polish and release
    - **story** TUT-T299 Fit and finish for 3.0 - wave 3
    - **story** TUT-T300 Docs current and owner sign-off for 3.0 - wave 3

### Unity.Cursory

- **epic** UC-T70 Playable online
  - **feature** UC-T72 Join by code over Relay
    - **task** UC-T39 Enable Unity Relay join codes in Unity.Cursory (follow-up to UM-T71, l - wave 4
  - **feature** UC-T73 Installed Windows players - wave 7
- **epic** UC-T71 Stable 1.0
  - **feature** UC-T74 Faithful, bug-free play
    - **task** UC-T64 Exhaustive bughunt - wave 0
  - **feature** UC-T75 Known as the maintained Cursory
    - **task** UC-T76 Name the successor - wave 0

### Unity.Multiplayer

- **epic** UM-T97 Stable kit
  - **feature** UM-T99 Kit without known bugs
    - **task** UM-T94 Exhaustive bughunt - wave 0
  - **feature** UM-T100 Consumers compile
    - **task** UM-T103 Consumer compile pass - wave 1
- **epic** UM-T98 Polish and release 3
  - **feature** UM-T101 Version and changelog
    - **task** UM-T104 Cut release 3 - wave 2
  - **feature** UM-T102 Documentation describes release 3
    - **task** UM-T105 Publish docs for 3 - wave 3

### Unity.Rea.Chain

- **epic** U.CHN-T120 Faithful port
  - **feature** U.CHN-T121 Faithful play without bugs
    - **task** U.CHN-T115 Exhaustive bughunt - wave 0
  - **feature** U.CHN-T122 Release play-through
    - **task** U.CHN-T126 Release play-through - wave 3
- **epic** U.CHN-T123 Windows release
  - **feature** U.CHN-T124 Installed Windows players - wave 7
  - **feature** U.CHN-T125 Owner sign-off
    - **task** U.CHN-T127 Owner plays Release - wave 8

### Unity.Rea.Hare

- **epic** U.HARE-T138 Faithful port
  - **feature** U.HARE-T139 Faithful play without bugs
    - **task** U.HARE-T123 Controls screen: while a binding listens, RoomFlowDirector's always-en - wave 0
    - **task** U.HARE-T133 Exhaustive bughunt - wave 0
  - **feature** U.HARE-T140 Release play-through
    - **task** U.HARE-T144 Release play-through - wave 3
- **epic** U.HARE-T141 Windows release
  - **feature** U.HARE-T142 Installed Windows players - wave 7
  - **feature** U.HARE-T143 Owner sign-off
    - **task** U.HARE-T145 Owner plays Release - wave 8
- **epic** U.HARE-T236 Enemy tuning in data
  - **feature** U.HARE-T237 Enemy rules held in data
    - **story** U.HARE-T238 Every enemy number from data - wave 9
- **epic** U.HARE-T239 The whole game online
  - **feature** U.HARE-T240 Combat online
    - **story** U.HARE-T241 Weapons online - wave 10
    - **story** U.HARE-T242 Health and respawn online - wave 10
  - **feature** U.HARE-T243 World online
    - **story** U.HARE-T244 Rocks and structures online - wave 11
    - **story** U.HARE-T245 Enemies and boss online - wave 12
    - **story** U.HARE-T246 Drops and helpers online - wave 13
  - **feature** U.HARE-T247 Session online
    - **story** U.HARE-T248 Shared level session - wave 9
    - **story** U.HARE-T249 Server and bots play a level - wave 14
  - **feature** U.HARE-T250 Polish and release
    - **story** U.HARE-T251 Docs and players current - wave 15
    - **story** U.HARE-T252 Owner plays online - wave 16

### Unity.Rea.Incognito

- **epic** U.INC-T63 Faithful port
  - **feature** U.INC-T64 Faithful play without bugs
    - **task** U.INC-T59 Exhaustive bughunt - wave 0
  - **feature** U.INC-T65 Release play-through
    - **task** U.INC-T69 Release play-through - wave 3
- **epic** U.INC-T66 Windows release
  - **feature** U.INC-T67 Installed Windows players - wave 7
  - **feature** U.INC-T68 Owner sign-off
    - **task** U.INC-T70 Owner plays Release - wave 8
- **epic** U.INC-T88 Online play verified
  - **feature** U.INC-T89 Two-machine online session
    - **story** U.INC-T90 Host and join on two machines - wave 9
    - **story** U.INC-T91 Online keeps the original rules - wave 10
  - **feature** U.INC-T92 Polish and release 1.1
    - **story** U.INC-T93 Redeploy, docs current, sign-off - wave 11

### Unity.Rea.Overworld

- **epic** U.OVW-T109 Faithful port
  - **feature** U.OVW-T110 Faithful play without bugs
    - **task** U.OVW-T105 Exhaustive bughunt - wave 0
  - **feature** U.OVW-T111 Release play-through
    - **task** U.OVW-T115 Release play-through - wave 3
- **epic** U.OVW-T112 Windows release
  - **feature** U.OVW-T113 Installed Windows players - wave 7
  - **feature** U.OVW-T114 Owner sign-off
    - **task** U.OVW-T116 Owner plays Release - wave 8
- **epic** U.OVW-T135 Online play verified
  - **feature** U.OVW-T136 Two-machine online session
    - **story** U.OVW-T137 Host and join on two machines - wave 9
    - **story** U.OVW-T138 Online keeps the original rules - wave 10
  - **feature** U.OVW-T139 Polish and release 1.1
    - **story** U.OVW-T140 Redeploy, docs current, sign-off - wave 11

### Unity.Rea.ProjectVania

- **epic** U.VAN-T46 Faithful port
  - **feature** U.VAN-T47 Faithful play without bugs
    - **task** U.VAN-T44 Exhaustive bughunt - wave 0
  - **feature** U.VAN-T48 Release play-through
    - **task** U.VAN-T52 Release play-through - wave 3
- **epic** U.VAN-T49 Windows release
  - **feature** U.VAN-T50 Installed Windows players - wave 7
  - **feature** U.VAN-T51 Owner sign-off
    - **task** U.VAN-T53 Owner plays Release - wave 8
- **epic** U.VAN-T70 Online play verified
  - **feature** U.VAN-T71 Two-machine online session
    - **story** U.VAN-T72 Host and join on two machines - wave 9
    - **story** U.VAN-T73 Online keeps the original rules - wave 10
  - **feature** U.VAN-T74 Polish and release 1.1
    - **story** U.VAN-T75 Redeploy, docs current, sign-off - wave 11

### Unity.Rea.QuickDuel

- **epic** UQD-T103 Faithful port
  - **feature** UQD-T105 Faithful play without bugs
    - **task** UQD-T100 Exhaustive bughunt - wave 0
  - **feature** UQD-T106 Release play-through
    - **task** UQD-T109 Release play-through - wave 3
- **epic** UQD-T104 Windows release
  - **feature** UQD-T107 Installed Windows players - wave 7
  - **feature** UQD-T108 Owner sign-off
    - **task** UQD-T110 Owner plays Release - wave 8
- **epic** UQD-T124 Online play verified
  - **feature** UQD-T125 Two-machine online session
    - **story** UQD-T126 Host and join on two machines - wave 9
    - **story** UQD-T127 Online keeps the original rules - wave 10
  - **feature** UQD-T128 Polish and release 1.1
    - **story** UQD-T129 Redeploy, docs current, sign-off - wave 11

### Unity.Rea.Ricochet

- **epic** U.RICO-T176 Faithful port
  - **feature** U.RICO-T177 Room parity with the original
    - **task** U.RICO-T167 Splash room parity: the original splashscreen room is on bg_black (roo - wave 0
    - **task** U.RICO-T168 Startup credits room parity: the original startup_credits room is on b - wave 0
    - **task** U.RICO-T173 Exhaustive bughunt - wave 0
  - **feature** U.RICO-T178 Parity play-through
    - **task** U.RICO-T165 End-to-end port verification (re-run after U.RICO-T161's gap tickets): - wave 2
    - **task** U.RICO-T166 Autowalk (-autowalk, Game.RunAutowalk) captures the front-end rooms un - wave 1
- **epic** U.RICO-T179 Online play
  - **feature** U.RICO-T180 Relay service connected
    - **task** U.RICO-T62 OWNER ACTION, not for agents: link Unity.Ricochet to a Unity Cloud pro - wave 0
  - **feature** U.RICO-T181 Join by code
    - **task** U.RICO-T22 Join by code cannot work in the shipped build: the project is not link - wave 4
- **epic** U.RICO-T182 Windows release
  - **feature** U.RICO-T183 Installed Windows players - wave 7
  - **feature** U.RICO-T184 Every push verified
    - **task** U.RICO-T164 OWNER ACTION, not for agents: add the UNITY_LICENSE (or UNITY_SERIAL + - wave 0
  - **feature** U.RICO-T185 Owner sign-off
    - **task** U.RICO-T186 Owner plays Release - wave 8

### Unity.Shared

- **epic** MAU-T25 Stable package
  - **feature** MAU-T27 Package core without known bugs
    - **task** MAU-T24 Exhaustive bughunt - wave 0
  - **feature** MAU-T28 Consumers compile
    - **task** MAU-T31 Consumer compile pass - wave 6
    - **task** MAU-T36 Unity.Shared follows the move - wave 5
- **epic** MAU-T26 Polish and release 2
  - **feature** MAU-T29 Changelog and version
    - **task** MAU-T32 Cut release 2 - wave 7

### UnityRonin

- **epic** U.RON-T34 Playable duel slice
  - **feature** U.RON-T35 Installed Windows and Android builds
    - **task** U.RON-T33 UnityRonin on R: - wave 7
  - **feature** U.RON-T36 Duel HUD and retry
    - **task** U.RON-T42 Duel health and combo HUD - wave 0
    - **task** U.RON-T43 Game-over and retry screen - wave 0
  - **feature** U.RON-T37 Sound cues
    - **task** U.RON-T44 CC0 sound cues - wave 0
  - **feature** U.RON-T38 Owner feel playtest
    - **task** U.RON-T45 Owner phone playtest - wave 8
- **epic** U.RON-T15 Multiplayer-ready seams
  - **feature** U.RON-T39 Command pipeline
    - **task** U.RON-T27 Command pipeline - wave 0
  - **feature** U.RON-T40 Authority and session
    - **task** U.RON-T28 State authority and ids - wave 1
    - **task** U.RON-T29 Session seam - wave 2
  - **feature** U.RON-T41 Two-player proof
    - **task** U.RON-T30 BIBLE law and two-player test - wave 3
    - **task** U.RON-T5 NUnit tests for SelfPlayInput's scripted duel answers staying in sync  - wave 3
- **epic** U.RON-T75 Real characters and animation
  - **feature** U.RON-T76 CC0 character models
    - **story** U.RON-T77 Real Samurai and enemies - wave 9
  - **feature** U.RON-T78 Duel animation
    - **story** U.RON-T79 Locomotion animation - wave 10
    - **story** U.RON-T80 Duel animation set - wave 10
- **epic** U.RON-T81 Duel gauntlet and balance
  - **feature** U.RON-T82 Duel gauntlet
    - **story** U.RON-T83 Rising difficulty - wave 9
    - **story** U.RON-T84 Run result and restart - wave 9
  - **feature** U.RON-T85 Polish and release 2.0
    - **story** U.RON-T86 Polish and sign-off - wave 11

### Unreal.Playground

- **epic** UNR-T129 Complete game loop
  - **feature** UNR-T133 Title and pause menus
    - **task** UNR-T142 Title screen - wave 0
    - **task** UNR-T143 Pause menu - wave 1
  - **feature** UNR-T134 Ending
    - **task** UNR-T144 Ending after both bosses - wave 1
  - **feature** UNR-T135 Playthrough pass
    - **task** UNR-T115 Exhaustive bughunt - wave 3
    - **task** UNR-T145 Full Release playthrough - wave 3
- **epic** UNR-T130 Combat complete
  - **feature** UNR-T136 Grapple animation
    - **task** UNR-T45 Grapple: fill in throw/reel/haul/land animation beats and timing (reop - wave 0
  - **feature** UNR-T137 Silver Soldier enemy
    - **story** UNR-T84 Add Silver Soldier (Sketchfab CC-BY) as a new bestiary enemy type
      - **task** UNR-T109 Retarget and BP - wave 1
      - **task** UNR-T110 ASoulsMonster subclass - wave 2
      - **task** UNR-T99 Convert Silver Soldier asset - wave 0
- **epic** UNR-T131 The slice ships
  - **feature** UNR-T139 Release packages
    - **task** UNR-T146 Shipping performance baseline - wave 4
  - **feature** UNR-T140 Only the shipping game's code
    - **task** UNR-T147 Remove unused pre-pivot classes - wave 0
  - **feature** UNR-T141 Docs match the game
    - **task** UNR-T148 Rewrite DESIGN.md - wave 0
- **epic** UNR-T171 Co-op slice
  - **feature** UNR-T172 Host and join
    - **story** UNR-T173 Host from title - wave 5
    - **story** UNR-T174 Join from title - wave 6
  - **feature** UNR-T175 Shared-world parity
    - **story** UNR-T176 Combat replicates - wave 7
    - **story** UNR-T177 Enemies fight everyone - wave 7
    - **story** UNR-T178 Traversal replicates - wave 7
    - **story** UNR-T179 Shared vehicles - wave 7
  - **feature** UNR-T180 Co-op death and progress
    - **story** UNR-T181 Co-op respawn - wave 7
    - **story** UNR-T182 Shared ending - wave 8
  - **feature** UNR-T183 Co-op polish and release
    - **story** UNR-T184 Two-player playthrough - wave 9

### Unreal.Shared

- **epic** UNRE-T6 Headless plugin 1.0
  - **feature** UNRE-T8 Plugin without known bugs
    - **task** UNRE-T5 Exhaustive bughunt - wave 0
  - **feature** UNRE-T9 Contract documented
    - **task** UNRE-T12 Changelog and consumers - wave 1
- **epic** UNRE-T7 Every Unreal game wired, 1.0 tagged
  - **feature** UNRE-T10 Consumer check
    - **task** UNRE-T13 Audit consuming projects - wave 0
  - **feature** UNRE-T11 Release tag
    - **task** UNRE-T14 Tag v1.0.0 - wave 2

### Unstuck

- **epic** UNS-T40 R: cutover
  - **feature** UNS-T41 Everything points at R:
    - **task** UNS-T38 Unstuck on R: - wave 0
  - **feature** UNS-T42 No C: install left
    - **task** UNS-T39 Unstuck C: cleanup - wave 1
