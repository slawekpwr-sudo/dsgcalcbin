.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showFileSaveDialog(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$cDirpathTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/TextView;)V
    .locals 0

    .line 1423
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->val$cDirpathTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 1426
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->val$cDirpathTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1427
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    .line 1428
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1429
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100551

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 1432
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1433
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1434
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1436
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->val$cDirpathTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1437
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1438
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    .line 1439
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1440
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1441
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FileName:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1442
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1444
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    if-nez p1, :cond_2

    .line 1445
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    new-instance v1, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    iget-object v2, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    .line 1447
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->setData(Ljava/util/List;)V

    .line 1448
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->notifyDataSetChanged()V

    :cond_3
    return-void
.end method
