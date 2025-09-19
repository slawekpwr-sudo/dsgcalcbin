.class Lcom/yanhua/femv2/support/InitResource$4;
.super Ljava/lang/Object;
.source "InitResource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/InitResource;->unzipSuccess(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/InitResource$Callback;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/yanhua/femv2/support/InitResource$4;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$4;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-interface {v0}, Lcom/yanhua/femv2/support/InitResource$Callback;->finished()V

    return-void
.end method
