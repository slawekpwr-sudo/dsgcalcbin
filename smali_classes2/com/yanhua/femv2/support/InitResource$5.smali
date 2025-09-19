.class Lcom/yanhua/femv2/support/InitResource$5;
.super Ljava/lang/Object;
.source "InitResource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/InitResource;->unzipStatus(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

.field final synthetic val$currentFileIndex:I

.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$percentage:I

.field final synthetic val$totalFileCount:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iput p2, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$percentage:I

    iput p3, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$currentFileIndex:I

    iput p4, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$totalFileCount:I

    iput-object p5, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$filePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 183
    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iget v3, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$percentage:I

    iget v4, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$currentFileIndex:I

    iget v5, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$totalFileCount:I

    iget-object v6, p0, Lcom/yanhua/femv2/support/InitResource$5;->val$filePath:Ljava/lang/String;

    const-wide/16 v1, 0x0

    invoke-interface/range {v0 .. v6}, Lcom/yanhua/femv2/support/InitResource$Callback;->progress(JIIILjava/lang/String;)V

    return-void
.end method
