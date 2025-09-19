.class Lcom/yanhua/femv2/activity/SplashActivity$14;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->checkForResUpdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;

.field final synthetic val$currentVersion:I

.field final synthetic val$downloadRoot:Ljava/lang/String;

.field final synthetic val$downloadVersion:I

.field final synthetic val$resRoot:Ljava/lang/String;

.field final synthetic val$versionFile:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 767
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$currentVersion:I

    iput p3, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$downloadVersion:I

    iput-object p4, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$downloadRoot:Ljava/lang/String;

    iput-object p5, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$resRoot:Ljava/lang/String;

    iput-object p6, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$versionFile:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 771
    iget v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$currentVersion:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    :goto_0
    iget v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$downloadVersion:I

    if-gt v0, v2, :cond_4

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    .line 772
    iget-object v4, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$downloadRoot:Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0}, Lcom/yanhua/femv2/utils/Util;->getUpdateResVerFolderName(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 773
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 774
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 775
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    .line 776
    array-length v6, v4

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_3

    aget-object v8, v4, v7

    .line 778
    :try_start_0
    new-instance v9, Ljava/io/File;

    new-array v10, v2, [Ljava/lang/String;

    aput-object v3, v10, v5

    aput-object v8, v10, v1

    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 779
    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 780
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    const-string v11, "fw_bin"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 781
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/yanhua/femv2/utils/FileUtils;->copyDir(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    return-void

    .line 784
    :cond_0
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    new-array v10, v2, [Ljava/lang/String;

    iget-object v11, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$resRoot:Ljava/lang/String;

    aput-object v11, v10, v5

    aput-object v8, v10, v1

    .line 785
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 784
    invoke-static {v9, v8}, Lcom/yanhua/femv2/utils/FileUtils;->copyDir(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    return-void

    :cond_1
    new-array v9, v2, [Ljava/lang/String;

    aput-object v3, v9, v5

    aput-object v8, v9, v1

    .line 789
    invoke-static {v9}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-array v10, v2, [Ljava/lang/String;

    iget-object v11, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$resRoot:Ljava/lang/String;

    aput-object v11, v10, v5

    aput-object v8, v10, v1

    .line 790
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 789
    invoke-static {v9, v8}, Lcom/yanhua/femv2/utils/FileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v8, :cond_2

    return-void

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 795
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void

    .line 800
    :cond_3
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->deleteDir(Ljava/lang/String;)V

    .line 801
    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$versionFile:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 802
    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1108(Lcom/yanhua/femv2/activity/SplashActivity;)I

    .line 803
    iget-object v2, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    new-instance v3, Lcom/yanhua/femv2/activity/SplashActivity$14$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/SplashActivity$14$1;-><init>(Lcom/yanhua/femv2/activity/SplashActivity$14;)V

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 812
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$downloadRoot:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->clearDirStake(Ljava/lang/String;)V

    .line 813
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->val$downloadRoot:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->deleteDir(Ljava/lang/String;)V

    .line 814
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$14;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/SplashActivity$14$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$14$2;-><init>(Lcom/yanhua/femv2/activity/SplashActivity$14;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
