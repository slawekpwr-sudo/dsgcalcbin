.class Lcom/yanhua/femv2/activity/HexEditorActivity$2;
.super Ljava/lang/Object;
.source "HexEditorActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/HexEditorActivity;->initCarMode(Lcom/yanhua/femv2/support/HexCarArg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/HexEditorActivity;Ljava/lang/String;)V
    .locals 0

    .line 362
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$2;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$2;->val$path:Ljava/lang/String;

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

    .line 365
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$2;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$2;->val$path:Ljava/lang/String;

    invoke-static {v1}, Lcom/yanhua/femv2/xml/XmlManager;->readCarXml(Ljava/lang/String;)Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$002(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    .line 366
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$2;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$100(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$2;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$000(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$200(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/support/HexCarArg;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Z

    return-void
.end method
