.class Lcom/yanhua/femv2/fragment/ToolFragment$4;
.super Ljava/lang/Object;
.source "ToolFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/ToolFragment;->handItemEvent(Lcom/yanhua/femv2/model/other/FunctionItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

.field final synthetic val$itemInfo:Lcom/yanhua/femv2/model/other/FunctionItem;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/ToolFragment;Lcom/yanhua/femv2/model/other/FunctionItem;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->val$itemInfo:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    .line 529
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->val$itemInfo:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "menual.xml"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    .line 530
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$300()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v1

    const-string v5, "current_version_number"

    const/4 v6, -0x1

    invoke-virtual {v1, v5, v6}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result v1

    .line 531
    sget-object v5, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->ACDP_II:Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;->getValue()I

    move-result v5

    if-ne v1, v5, :cond_0

    new-array v1, v0, [Ljava/lang/String;

    .line 532
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->val$itemInfo:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "menual-II.xml"

    aput-object v2, v1, v4

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    new-array v1, v0, [Ljava/lang/String;

    .line 534
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->val$itemInfo:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v5}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    aput-object v2, v1, v4

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 536
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSyn(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, ".using"

    .line 538
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    .line 537
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 539
    invoke-static {v0}, Lcom/yanhua/femv2/xml/xml/ParserMenual;->parserMenual(Ljava/lang/String;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v0

    if-nez v0, :cond_1

    .line 541
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8bfb\u53d6\u83dc\u5355\u6587\u4ef6\u5931\u8d25."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 544
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/MenuManager;->setMenu(Lcom/yanhua/femv2/xml/mode/Menual;)V

    .line 545
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "class"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 546
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/support/MenuManager;->getRootMenu()Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/xml/mode/Menual;->getAttrObj()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "dir"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$902(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "image-text"

    .line 547
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 548
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/ToolFragment$4$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/ToolFragment$4$1;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$4;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_2
    const-string v1, "text"

    .line 563
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 564
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment$4;->this$0:Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/ToolFragment$4$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/ToolFragment$4$2;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment$4;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 580
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u672a\u77e5\u7684\u663e\u793a\u7c7b\u578b..."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 583
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/fragment/ToolFragment;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u6587\u4ef6\u4e0d\u5b58\u5728."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method
