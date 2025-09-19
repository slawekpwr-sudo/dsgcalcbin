.class Lcom/yanhua/femv2/fragment/HexMainFragment$2;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->showDevSelectDlg(JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

.field final synthetic val$finalPath:Ljava/lang/String;

.field final synthetic val$id:J


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;JLjava/lang/String;)V
    .locals 0

    .line 432
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-wide p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->val$id:J

    iput-object p4, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->val$finalPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 3

    .line 435
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$100(Lcom/yanhua/femv2/fragment/HexMainFragment;)Landroid/app/Dialog;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$200(Lcom/yanhua/femv2/fragment/HexMainFragment;Landroid/app/Dialog;)V

    .line 436
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;-><init>(Landroid/content/Context;)V

    .line 437
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 438
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->show()V

    .line 439
    iget-wide v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->val$id:J

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->setId(J)V

    .line 440
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const v2, 0x7f100400

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->setRootPath(Ljava/lang/String;)V

    .line 443
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->val$finalPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/json/XML;->toJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 450
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->setMenuObject(Lorg/json/JSONObject;)V

    .line 451
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$2;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$102(Lcom/yanhua/femv2/fragment/HexMainFragment;Landroid/app/Dialog;)Landroid/app/Dialog;

    return-void

    :catch_0
    move-exception v0

    .line 445
    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JSON exception"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method
