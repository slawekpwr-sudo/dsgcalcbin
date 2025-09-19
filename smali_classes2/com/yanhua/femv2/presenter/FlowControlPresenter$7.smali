.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/presenter/FlowControlPresenter;->loadUrl(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;)V
    .locals 0

    .line 506
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iput-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 510
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$400(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;->val$url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
