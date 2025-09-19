.class Lcom/yanhua/femv2/acdp2tcp/Controller$5$1;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/acdp2tcp/Controller$5;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/Controller$5;)V
    .locals 0

    .line 536
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$5$1;->this$1:Lcom/yanhua/femv2/acdp2tcp/Controller$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 539
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->dismissProcessState()V

    return-void
.end method
