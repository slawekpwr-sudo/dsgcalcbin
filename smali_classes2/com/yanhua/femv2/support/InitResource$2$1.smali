.class Lcom/yanhua/femv2/support/InitResource$2$1;
.super Ljava/lang/Object;
.source "InitResource.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/InitResource$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/InitResource$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/InitResource$2;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 120
    iget-object p1, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object p1, p1, Lcom/yanhua/femv2/support/InitResource$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object v0, v0, Lcom/yanhua/femv2/support/InitResource$2;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    iget-object v1, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object v1, v1, Lcom/yanhua/femv2/support/InitResource$2;->val$context:Landroid/content/Context;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const p2, 0x7f10057d

    invoke-virtual {v1, p2, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/yanhua/femv2/support/InitResource;->access$400(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V

    return-void
.end method

.method public status(IIILjava/lang/String;)V
    .locals 7

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object v1, v0, Lcom/yanhua/femv2/support/InitResource$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object v2, v0, Lcom/yanhua/femv2/support/InitResource$2;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-static/range {v1 .. v6}, Lcom/yanhua/femv2/support/InitResource;->access$600(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 1

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object p1, p1, Lcom/yanhua/femv2/support/InitResource$2;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/support/InitResource$2$1;->this$0:Lcom/yanhua/femv2/support/InitResource$2;

    iget-object v0, v0, Lcom/yanhua/femv2/support/InitResource$2;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/InitResource;->access$500(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    return-void
.end method
