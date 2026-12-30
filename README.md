# Planet Portal

![Portal badge](graphics/icons/portal.png) **Factorio 2.1 · Space Age · MIT**

Move items or balance fluids between two locations, including different planets.
Back up your save before testing 0.4.1. Place `planet-portal_0.4.1.zip` in the Factorio mods folder and enable Planet Portal.

## Pair your first endpoints

1. Craft two portal belts from four underground belts of the same tier, or two portal pipes from four underground pipes.
2. Place both endpoints on the same force. For belts, use one input and one output. Rotate with **R** if the forms match.
3. Left-click an endpoint and choose **Select** beside the destination. Cyan rings indicate a link. They remain visible even when flow is blocked.
4. Click again for the partner camera, map jump or **Unpair**. Use `/list-portals` to inspect status and GPS links.

Belts preserve lane and quality. Every two ticks each lane attempts one item if the output has room. Special stack data such as blueprint contents is not preserved by the item reconstruction code. Keep unique items off these belts.
Pipes share the same fluid equally, with a volume-weighted temperature. Different fluids block transfer.

## 中文指南

需要 Factorio 2.1 和太空时代。升级前请备份存档，将压缩包放入 mods 文件夹并启用模组。

用四个同级地下传送带或四根地下管道制作一对端点。在同一阵营放置两端，可以跨星球。传送带须一进一出，按 R 调整。左键点击一端并选择另一端。青色环表示已配对，堵塞时仍显示。再次点击可预览、跳转或解除配对。输入 `/list-portals` 查看状态和位置。

传送带按左右两道分别传送，保留品质。请勿传送蓝图等带独有数据的物品。管道均分同种流体，按体积加权计算温度，异种流体不混合。

## Integration and verification

The `planet-portal` remote interface provides `register(entity)` → stable ID, `pair(id1, id2)` → boolean and `get_portals()` → records by ID. Existing links must be removed before pairing again.
Run `texlua tests/regression.lua` from the repository root. See [review and game checks](REVIEW.md) before publishing.
