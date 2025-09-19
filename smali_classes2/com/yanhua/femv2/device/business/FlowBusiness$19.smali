.class Lcom/yanhua/femv2/device/business/FlowBusiness$19;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->loadFile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$cfilepath:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/TextView;)V
    .locals 0

    .line 2932
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->val$cfilepath:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 2936
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->val$cfilepath:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2937
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    .line 2938
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2939
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2940
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100551

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 2943
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2944
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2945
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 2947
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->val$cfilepath:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2948
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2949
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 2950
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_3

    .line 2951
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 2952
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FileName:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2953
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".bin"

    .line 2954
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2955
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2958
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    move-result-object p1

    if-nez p1, :cond_4

    .line 2959
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance v1, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    iget-object v2, p1, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1902(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/yanhua/femv2/adapter/LoadingFileAdapter;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    .line 2961
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->setData(Ljava/util/List;)V

    .line 2962
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$19;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->notifyDataSetChanged()V

    :cond_5
    return-void
.end method
