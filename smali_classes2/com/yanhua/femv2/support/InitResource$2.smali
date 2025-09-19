.class Lcom/yanhua/femv2/support/InitResource$2;
.super Ljava/lang/Object;
.source "InitResource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/InitResource;->unzipGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/yanhua/femv2/support/InitResource$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yanhua/femv2/support/InitResource$2;->val$callback:Lcom/yanhua/femv2/support/InitResource$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 116
    new-instance v0, Lcom/yanhua/femv2/utils/ZipFiles;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/utils/ZipFiles;-><init>(I)V

    .line 117
    new-instance v1, Lcom/yanhua/femv2/support/InitResource$2$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/support/InitResource$2$1;-><init>(Lcom/yanhua/femv2/support/InitResource$2;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/ZipFiles;->setCallback(Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 148
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$300()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$700()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->clearDirStake(Ljava/lang/String;)V

    .line 149
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$300()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/ZipFiles;->unZip(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method
