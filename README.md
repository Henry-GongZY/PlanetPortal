# Planet Portal

[简体中文](#zh-cn) · [English](#en) · [日本語](#ja) · [한국어](#ko) · [Mod API](#api)

![Planet Portal](graphics/icons/portal.png) **0.4.1** · Factorio **2.1** · **Space Age** · [MIT](LICENSE)

<a id="zh-cn"></a>
## 简体中文

用空间传送带跨星球输送物品，或用空间地下管道平衡两端的流体。也可以在同一星球上连接两座工厂。

**安装与升级**  
0.4.1 仍待游戏内验证。请先备份存档，启用「太空时代」，将 `planet-portal_0.4.1.zip` 放入 Factorio 的 `mods` 目录，然后在模组菜单启用 Planet Portal。从源码安装时，将文件夹命名为 `planet-portal_0.4.1`，确保其下一层直接包含 `info.json`。升级后请检查旧配对，重复登记的端点可能需要重新连接。

**第一次配对**

1. 用 4 个同级地下传送带制作 2 个空间传送带，或用 4 根地下管道制作 2 根空间地下管道。
2. 在同一阵营放置两端。传送带需要一进一出，按 **R** 调整。管道不分方向。
3. 左键点击一端，在目标旁点击「选择」。青色环表示已经配对，堵塞时也会显示。
4. 再次点击可预览另一端、跳转到地图位置或点击「解锁」解除配对。输入 `/list-portals` 查看状态与 GPS 链接。

**排查与限制**  
列表为空时，检查目标是否同类、同阵营且尚未配对。每 2 个游戏刻检查一次传输，传送带左右两道独立工作，保留物品品质。管道只均分同种流体，温度按体积加权计算。

> **请勿传送蓝图等带有独有数据的物品。** 当前版本只重建名称、数量和品质，可能丢失物品内容。

<a id="en"></a>
## English

Send items between planets with Portal Belts, or balance fluids with Portal Pipes. Both also work between factories on the same planet.

**Install or upgrade**  
Version 0.4.1 still needs in-game verification. Back up your save, enable Space Age, place `planet-portal_0.4.1.zip` in Factorio’s `mods` directory and enable Planet Portal in the Mods menu. For a source install, put `info.json` directly inside the `planet-portal_0.4.1` folder with the other mod files. Check existing links after upgrading. Duplicate registrations may need pairing again.

**Make your first link**

1. Craft two Portal Belts from four underground belts of the same tier, or two Portal Pipes from four pipes to ground.
2. Place both endpoints on the same force. Belts need one input and one output. Press **R** to change orientation. Pipes work in either direction.
3. Left-click an endpoint and click **Select** beside its partner. Cyan rings indicate a link even when flow is blocked.
4. Click again to preview the partner, jump to its map location or **Unpair**. Run `/list-portals` for status and GPS links.

**Troubleshooting and limits**  
If the list is empty, check for an unpaired endpoint of the same kind and force. Transfers run every two ticks. Belt lanes operate independently and retain quality. Pipes split a single fluid evenly at a volume-weighted temperature. Different fluids block transfer.

> **Keep blueprints and other items with unique data off portal belts.** Only the name, count and quality are reconstructed. Item contents may be lost.

<a id="ja"></a>
## 日本語

ポータルベルトで惑星間にアイテムを運び、ポータル地下パイプで両端の流体量を均等にできます。同じ惑星の工場同士でも使えます。

**導入と更新**  
0.4.1 はゲーム内での動作確認がまだ済んでいません。セーブデータをバックアップし、Space Age を有効にしてください。Factorio の `mods` に `planet-portal_0.4.1.zip` を入れ、MOD メニューで Planet Portal を有効にします。ソースから導入する場合は、`planet-portal_0.4.1` フォルダーの直下に `info.json` と関連ファイルを配置します。更新後はペアを確認してください。重複登録されていた端点は再設定が必要な場合があります。

**ペアの設定**

1. 同じ等級の地下搬送ベルト 4 個からポータルベルト 2 個、または地下パイプ 4 本からポータル地下パイプ 2 本を作ります。
2. 両端を同じ勢力で設置します。ベルトは入力側と出力側が必要です。**R** で向きを調整します。パイプは双方向です。
3. 片方を左クリックし、接続先の「選択」を押します。水色のリングはペア設定済みの印で、搬送が詰まっていても表示されます。
4. もう一度クリックすると、接続先のプレビュー、マップへの移動、「ペア解除」ができます。`/list-portals` で状態と GPS リンクを確認できます。

**確認事項と制限**  
候補がない場合は、同じ勢力に同じ種類の未設定の端点があるか確認してください。転送は 2 ティックごとに行われます。ベルトは左右のレーンと品質を維持します。パイプは同じ種類の流体を均等に分け、温度は体積で加重平均します。異なる流体は転送されません。

> **設計図など、固有のデータを持つアイテムは転送しないでください。** 名前、個数、品質だけが復元されるため、内容が失われるおそれがあります。

<a id="ko"></a>
## 한국어

포털 벨트로 행성 사이에 아이템을 보내거나 포털 지하 파이프로 양쪽의 유체량을 균등하게 맞출 수 있습니다. 같은 행성에 있는 공장끼리도 연결할 수 있습니다.

**설치 및 업데이트**  
0.4.1은 아직 게임 내 검증이 끝나지 않았습니다. 저장 파일을 백업하고 Space Age를 활성화하세요. Factorio의 `mods` 폴더에 `planet-portal_0.4.1.zip`을 넣고 모드 메뉴에서 Planet Portal을 활성화하세요. 소스에서 설치할 때는 `planet-portal_0.4.1` 폴더 바로 아래에 `info.json`과 나머지 파일을 두세요. 업데이트 후에는 기존 연결을 확인하세요. 중복 등록된 지점은 다시 연결해야 할 수 있습니다.

**처음 연결하기**

1. 같은 등급의 지하 벨트 4개로 포털 벨트 2개를 만들거나 지하 파이프 4개로 포털 지하 파이프 2개를 만드세요.
2. 양쪽을 같은 세력에 설치하세요. 벨트는 한쪽이 입력, 다른 쪽이 출력이어야 합니다. **R**로 방향을 조정하세요. 파이프는 양방향으로 작동합니다.
3. 한쪽을 왼쪽 클릭하고 연결할 대상 옆의 **선택**을 누르세요. 청록색 고리는 연결 상태를 나타내며 흐름이 막혀도 표시됩니다.
4. 다시 클릭하면 상대편 미리 보기, 지도 이동 또는 **페어 해제**가 가능합니다. `/list-portals`로 상태와 GPS 링크를 확인하세요.

**문제 해결 및 제한 사항**  
목록이 비어 있으면 같은 세력에 아직 연결되지 않은 같은 종류의 대상이 있는지 확인하세요. 2틱마다 전송을 시도합니다. 벨트는 좌우 운송 라인과 품질을 유지합니다. 파이프는 같은 종류의 유체만 균등하게 나누며 온도는 부피에 따라 가중 평균합니다. 유체 종류가 다르면 전송이 멈춥니다.

> **설계도처럼 고유 데이터가 있는 아이템은 보내지 마세요.** 이름, 수량, 품질만 복원하므로 내용이 사라질 수 있습니다.

<a id="api"></a>
## Mod API

Use `remote.call("planet-portal", method, ...)` from another mod.

| Method | Result |
| --- | --- |
| `register(entity)` | Portal ID for a supported entity, otherwise `nil`. Repeated calls return the same ID. |
| `pair(id1, id2)` | Boolean. Unpair existing links first. |
| `get_portals()` | Records indexed by portal ID. |

Run `texlua tests/regression.lua` from the repository root. See the [change log](changelog.txt) and [in-game verification checklist](REVIEW.md).
