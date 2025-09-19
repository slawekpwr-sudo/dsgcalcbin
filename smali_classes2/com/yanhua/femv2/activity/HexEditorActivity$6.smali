.class Lcom/yanhua/femv2/activity/HexEditorActivity$6;
.super Ljava/lang/Object;
.source "HexEditorActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/HexEditorActivity;->initTipModeMapAndPinConf(Lcom/yanhua/femv2/support/HexCarArg;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

.field final synthetic val$pathBusinessTip:Ljava/lang/String;

.field final synthetic val$pathPubTip:Ljava/lang/String;

.field final synthetic val$pinPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/HexEditorActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 514
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->val$pathBusinessTip:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->val$pathPubTip:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->val$pinPath:Ljava/lang/String;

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
    .locals 5

    .line 517
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->val$pathBusinessTip:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$400(Lcom/yanhua/femv2/activity/HexEditorActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/xml/XmlManager;->readTxt(Ljava/lang/String;Ljava/util/Map;)V

    .line 518
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->val$pathPubTip:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$400(Lcom/yanhua/femv2/activity/HexEditorActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/xml/XmlManager;->readTxt(Ljava/lang/String;Ljava/util/Map;)V

    .line 519
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->val$pinPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 520
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const v2, 0x7f1003d1

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_1

    .line 521
    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/xml/XmlManager;->parserXml(Ljava/io/File;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$502(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/xml/mode/PinConfig;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    .line 522
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$500(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object v0

    if-nez v0, :cond_0

    .line 523
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v4, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showAlertDlg(JLjava/lang/String;)V

    return-void

    .line 527
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/model/hex/DevConnInfo;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$100(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/support/HexCarArg;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$100(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/support/HexCarArg;->getEcu()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/model/hex/DevConnInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 529
    invoke-virtual {v0}, Lcom/yanhua/femv2/model/hex/DevConnInfo;->getConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object v0

    const-string v2, "pin_config_key"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 530
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    const-class v2, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    .line 532
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$6;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v4, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showAlertDlg(JLjava/lang/String;)V

    :goto_0
    return-void
.end method
