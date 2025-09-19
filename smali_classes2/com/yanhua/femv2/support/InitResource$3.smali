.class Lcom/yanhua/femv2/support/InitResource$3;
.super Ljava/lang/Object;
.source "InitResource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/InitResource;->unzipErr(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/yanhua/femv2/support/InitResource$3;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iput-object p2, p0, Lcom/yanhua/femv2/support/InitResource$3;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$3;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iget-object v1, p0, Lcom/yanhua/femv2/support/InitResource$3;->val$msg:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/yanhua/femv2/support/InitResource$Callback;->error(Ljava/lang/String;)V

    return-void
.end method
