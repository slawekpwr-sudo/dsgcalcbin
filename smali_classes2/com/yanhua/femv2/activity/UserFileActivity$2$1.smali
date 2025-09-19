.class Lcom/yanhua/femv2/activity/UserFileActivity$2$1;
.super Ljava/lang/Object;
.source "UserFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UserFileActivity$2;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

.field final synthetic val$item:Lcom/yanhua/femv2/model/other/FunctionItem;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UserFileActivity$2;Lcom/yanhua/femv2/model/other/FunctionItem;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->val$item:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    .line 193
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->val$item:Lcom/yanhua/femv2/model/other/FunctionItem;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "menual.xml"

    aput-object v4, v1, v2

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 194
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/yanhua/femv2/support/LocalResManager;->checkResSyn(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-array v0, v0, [Ljava/lang/String;

    const-string v4, ".using"

    .line 196
    invoke-static {v4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    aput-object v1, v0, v2

    .line 195
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 197
    invoke-static {v0}, Lcom/yanhua/femv2/xml/xml/ParserMenual;->parserMenual(Ljava/lang/String;)Lcom/yanhua/femv2/xml/mode/Menual;

    move-result-object v0

    if-nez v0, :cond_0

    .line 199
    invoke-static {}, Lcom/yanhua/femv2/activity/UserFileActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u8bfb\u53d6\u83dc\u5355\u6587\u4ef6\u5931\u8d25."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 202
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/support/MenuManager;->getInstance()Lcom/yanhua/femv2/support/MenuManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/MenuManager;->setMenu(Lcom/yanhua/femv2/xml/mode/Menual;)V

    .line 203
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UserFileActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/UserFileActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UserFileActivity$2;->this$0:Lcom/yanhua/femv2/activity/UserFileActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UserFileActivity$2$1$1;-><init>(Lcom/yanhua/femv2/activity/UserFileActivity$2$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UserFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
