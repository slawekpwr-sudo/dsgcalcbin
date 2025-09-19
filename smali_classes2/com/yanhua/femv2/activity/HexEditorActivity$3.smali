.class Lcom/yanhua/femv2/activity/HexEditorActivity$3;
.super Ljava/lang/Object;
.source "HexEditorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/HexEditorActivity;->startBussiness()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/HexEditorActivity;)V
    .locals 0

    .line 397
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$3;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 400
    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->CURRENT_VERSION_NUMBER:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 401
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$3;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->access$300(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/presenter/HexPresenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->startBusiness()V

    goto :goto_0

    .line 403
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity$3;->this$0:Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->checkDevLoadStatus()V

    :goto_0
    return-void
.end method
