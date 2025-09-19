.class public Lio/rong/imkit/widget/adapter/FileListAdapter;
.super Landroid/widget/BaseAdapter;
.source "FileListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectedFiles:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/util/HashSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;",
            "Ljava/util/HashSet<",
            "Lio/rong/imkit/model/FileInfo;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 29
    iput-object p2, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mFileList:Ljava/util/List;

    .line 30
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mContext:Landroid/content/Context;

    .line 31
    iput-object p3, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mSelectedFiles:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 36
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mFileList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 2

    .line 42
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mFileList:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 45
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    return-object v1

    .line 48
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mFileList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 59
    iget-object p2, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$layout;->rc_wi_file_list_adapter:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 60
    new-instance p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;-><init>(Lio/rong/imkit/widget/adapter/FileListAdapter;Lio/rong/imkit/widget/adapter/FileListAdapter$1;)V

    .line 61
    sget v0, Lio/rong/imkit/R$id;->rc_wi_ad_iv_file_check_state:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileCheckStateImageView:Landroid/widget/ImageView;

    .line 62
    sget v0, Lio/rong/imkit/R$id;->rc_wi_ad_iv_file_icon:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileIconImageView:Landroid/widget/ImageView;

    .line 63
    sget v0, Lio/rong/imkit/R$id;->rc_wi_ad_tv_file_name:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileNameTextView:Landroid/widget/TextView;

    .line 64
    sget v0, Lio/rong/imkit/R$id;->rc_wi_ad_tv_file_details:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileDetailsTextView:Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mFileList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/FileInfo;

    .line 67
    iget-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileNameTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 69
    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->getFileSize()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileDetailsTextView:Landroid/widget/TextView;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$string;->rc_ad_folder_no_files:I

    invoke-virtual {v1, v2}, Lio/rong/imkit/RongContext;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 73
    :cond_0
    iget-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileDetailsTextView:Landroid/widget/TextView;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v5

    sget v6, Lio/rong/imkit/R$string;->rc_ad_folder_files_number:I

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {v5, v6, v2}, Lio/rong/imkit/RongContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    :goto_0
    iget-object p3, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileIconImageView:Landroid/widget/ImageView;

    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getFileIconResource(Lio/rong/imkit/model/FileInfo;)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 76
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/widget/adapter/FileListAdapter;->mSelectedFiles:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 77
    iget-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileCheckStateImageView:Landroid/widget/ImageView;

    sget v3, Lio/rong/imkit/R$drawable;->rc_ad_list_file_checked:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 79
    :cond_2
    iget-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileCheckStateImageView:Landroid/widget/ImageView;

    sget v3, Lio/rong/imkit/R$drawable;->rc_ad_list_file_unchecked:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 81
    :goto_1
    iget-object v0, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileDetailsTextView:Landroid/widget/TextView;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v3

    sget v4, Lio/rong/imkit/R$string;->rc_ad_file_size:I

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->getFileSize()J

    move-result-wide v5

    invoke-static {v5, v6}, Lio/rong/imkit/utils/FileTypeUtils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v1

    invoke-virtual {v3, v4, v2}, Lio/rong/imkit/RongContext;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    iget-object p3, p3, Lio/rong/imkit/widget/adapter/FileListAdapter$ViewHolder;->fileIconImageView:Landroid/widget/ImageView;

    invoke-static {p1}, Lio/rong/imkit/utils/FileTypeUtils;->getFileIconResource(Lio/rong/imkit/model/FileInfo;)I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 84
    invoke-virtual {p1}, Lio/rong/imkit/model/FileInfo;->getFileSize()J

    move-result-wide v0

    invoke-static {}, Lio/rong/imkit/RongConfigurationManager;->getInstance()Lio/rong/imkit/RongConfigurationManager;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/rong/imkit/RongConfigurationManager;->getFileMaxSize(Landroid/content/Context;)I

    move-result p1

    int-to-long v2, p1

    const-wide/16 v4, 0x400

    mul-long v2, v2, v4

    mul-long v2, v2, v4

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    const p1, 0x3ecccccd    # 0.4f

    .line 85
    invoke-virtual {p2, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_3
    :goto_2
    return-object p2
.end method
