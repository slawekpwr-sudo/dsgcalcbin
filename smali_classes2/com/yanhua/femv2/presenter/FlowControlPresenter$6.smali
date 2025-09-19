.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/FlowControlPresenter;->processJs2APP(ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

.field final synthetic val$s1:Ljava/lang/String;

.field final synthetic val$s2:Ljava/lang/String;

.field final synthetic val$s3:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 369
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iput-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->val$s1:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->val$s2:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->val$s3:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 3

    .line 378
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100210

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ef

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$200(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 4

    .line 372
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->val$s1:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->val$s2:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->val$s3:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/yanhua/localserver/YHLocalServer;->server(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 373
    iget-object v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    const/16 v2, 0xbcd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
