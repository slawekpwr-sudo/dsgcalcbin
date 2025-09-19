.class Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$req:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iput-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;->val$req:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 283
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;->val$req:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->exeBissiness(Ljava/lang/String;)V

    return-void
.end method
