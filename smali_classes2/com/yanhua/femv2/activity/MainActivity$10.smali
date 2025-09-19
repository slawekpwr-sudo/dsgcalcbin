.class Lcom/yanhua/femv2/activity/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->checkForResUpdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;

.field final synthetic val$currentVersion:I

.field final synthetic val$downloadRoot:Ljava/lang/String;

.field final synthetic val$downloadVersion:I

.field final synthetic val$resRoot:Ljava/lang/String;

.field final synthetic val$versionFile:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1502
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$currentVersion:I

    iput p3, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$downloadVersion:I

    iput-object p4, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$downloadRoot:Ljava/lang/String;

    iput-object p5, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$resRoot:Ljava/lang/String;

    iput-object p6, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$versionFile:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 1506
    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$currentVersion:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    :goto_0
    iget v2, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$downloadVersion:I

    if-gt v0, v2, :cond_5

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    .line 1507
    iget-object v4, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$downloadRoot:Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0}, Lcom/yanhua/femv2/utils/Util;->getUpdateResVerFolderName(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1508
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1509
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1510
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    return-void

    .line 1514
    :cond_0
    array-length v6, v4

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_4

    aget-object v8, v4, v7

    .line 1516
    :try_start_0
    new-instance v9, Ljava/io/File;

    new-array v10, v2, [Ljava/lang/String;

    aput-object v3, v10, v5

    aput-object v8, v10, v1

    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1517
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 1518
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    const-string v11, "fw_bin"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 1519
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/yanhua/femv2/utils/FileUtils;->copyDir(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    return-void

    .line 1522
    :cond_1
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    new-array v10, v2, [Ljava/lang/String;

    iget-object v11, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$resRoot:Ljava/lang/String;

    aput-object v11, v10, v5

    aput-object v8, v10, v1

    .line 1523
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1522
    invoke-static {v9, v8}, Lcom/yanhua/femv2/utils/FileUtils;->copyDir(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3

    return-void

    :cond_2
    new-array v9, v2, [Ljava/lang/String;

    aput-object v3, v9, v5

    aput-object v8, v9, v1

    .line 1527
    invoke-static {v9}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-array v10, v2, [Ljava/lang/String;

    iget-object v11, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$resRoot:Ljava/lang/String;

    aput-object v11, v10, v5

    aput-object v8, v10, v1

    .line 1528
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1527
    invoke-static {v9, v8}, Lcom/yanhua/femv2/utils/FileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v8, :cond_3

    return-void

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1533
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void

    .line 1538
    :cond_4
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->deleteDir(Ljava/lang/String;)V

    .line 1539
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$versionFile:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 1541
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$downloadRoot:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->clearDirStake(Ljava/lang/String;)V

    .line 1542
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->val$downloadRoot:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->deleteDir(Ljava/lang/String;)V

    .line 1544
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$10;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$10$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/MainActivity$10$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$10;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
