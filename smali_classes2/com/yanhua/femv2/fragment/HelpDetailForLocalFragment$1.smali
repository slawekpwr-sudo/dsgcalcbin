.class Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;
.super Ljava/lang/Object;
.source "HelpDetailForLocalFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->resetHelpContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->dismissProcessState()V

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 15

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "CCDP_Web"

    .line 104
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$path:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v1, v5

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-static {v1, v3}, Lcom/yanhua/femv2/xml/XmlManager;->readHelpTxt(Ljava/lang/String;Ljava/util/List;)V

    .line 105
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 107
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    const/4 v1, 0x0

    .line 108
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 110
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/TipMode;->getDesc()Ljava/lang/String;

    move-result-object v9

    .line 111
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v13

    .line 112
    invoke-static {v9}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 113
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$000(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;)Landroid/util/SparseArray;

    move-result-object v3

    new-instance v6, Lcom/yanhua/femv2/model/hex/HelpItemInfo;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->val$list:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v8}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "\\n"

    const-string v10, "\n"

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v5, v7, v8}, Lcom/yanhua/femv2/model/hex/HelpItemInfo;-><init>(ILandroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v3, v1, v6}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    goto :goto_2

    .line 115
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$100()Ljava/lang/String;

    move-result-object v3

    .line 116
    invoke-static {}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$200()Ljava/lang/String;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 117
    invoke-static {}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$200()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$200()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    add-int/2addr v6, v5

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    new-array v6, v0, [Ljava/lang/String;

    .line 118
    invoke-static {}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->access$100()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    aput-object v3, v6, v5

    invoke-static {v6}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1
    move-object v10, v3

    .line 121
    invoke-static {v13}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    const/4 v6, 0x4

    if-nez v3, :cond_2

    const/4 v12, 0x4

    goto :goto_1

    :cond_2
    const/4 v12, 0x0

    :goto_1
    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v4

    .line 129
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v5

    const-string v7, "Business/images/carType/img/"

    aput-object v7, v3, v0

    const/4 v7, 0x3

    aput-object v10, v3, v7

    aput-object v9, v3, v6

    .line 128
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 131
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    new-instance v14, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;

    move-object v6, v14

    move-object v7, p0

    move v11, v1

    invoke-direct/range {v6 .. v13}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1$1;-><init>(Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    invoke-interface {v3, v14}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 175
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment$1;->this$0:Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;

    invoke-virtual {v1}, Lcom/yanhua/femv2/fragment/HelpDetailForLocalFragment;->dismissProcessState()V

    .line 176
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-void
.end method
