.class public Lcom/yanhua/femv2/adapter/FileManagerAdapter;
.super Landroid/widget/BaseAdapter;
.source "FileManagerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private fileBmp:Landroid/graphics/Bitmap;

.field private fileList:[Ljava/io/File;

.field private folderBmp:Landroid/graphics/Bitmap;

.field private inflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>([Ljava/io/File;Landroid/content/Context;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 30
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->context:Landroid/content/Context;

    .line 31
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileList:[Ljava/io/File;

    .line 32
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 33
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e0026

    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->folderBmp:Landroid/graphics/Bitmap;

    .line 34
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0e000e

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileBmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method private bindItemData(Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;Ljava/io/File;)V
    .locals 9

    .line 80
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    .line 81
    iget-object v1, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileIconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->folderBmp:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileBmp:Landroid/graphics/Bitmap;

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 82
    iget-object v1, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileNameView:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v0, :cond_2

    .line 84
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    const-string v5, "%d %s"

    const-wide/16 v6, 0x400

    cmp-long v8, v0, v6

    if-ltz v8, :cond_1

    .line 85
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    div-long/2addr v0, v6

    .line 86
    iget-object v6, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileSizeView:Landroid/widget/TextView;

    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v4, v3

    const-string v0, "KB"

    aput-object v0, v4, v2

    invoke-static {v7, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 88
    :cond_1
    iget-object v0, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileSizeView:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v4, v3

    const-string v3, "B"

    aput-object v3, v4, v2

    invoke-static {v1, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 91
    :cond_2
    iget-object v0, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileSizeView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->context:Landroid/content/Context;

    const v2, 0x7f100140

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    :goto_1
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 94
    new-instance p2, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v3, "yyyy/MM/dd HH:mm:ss"

    invoke-direct {p2, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 95
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 96
    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->lastModifiedView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private bindItemView(Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;Landroid/view/View;)V
    .locals 1

    const v0, 0x7f090152

    .line 100
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileIconView:Landroid/widget/ImageView;

    const v0, 0x7f090153

    .line 101
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileNameView:Landroid/widget/TextView;

    const v0, 0x7f090155

    .line 102
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->fileSizeView:Landroid/widget/TextView;

    const v0, 0x7f09014f

    .line 103
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->lastModifiedView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileList:[Ljava/io/File;

    if-eqz v0, :cond_0

    array-length v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getFileList()[Ljava/io/File;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileList:[Ljava/io/File;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileList:[Ljava/io/File;

    if-eqz v0, :cond_0

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 64
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pos:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "FM-Adapter"

    invoke-static {v0, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p2, :cond_0

    .line 66
    new-instance p2, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;-><init>(Lcom/yanhua/femv2/adapter/FileManagerAdapter;)V

    .line 67
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00c3

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    .line 68
    invoke-direct {p0, p2, p3}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->bindItemView(Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;Landroid/view/View;)V

    .line 69
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 71
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;

    move-object v2, p3

    move-object p3, p2

    move-object p2, v2

    .line 74
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileList:[Ljava/io/File;

    aget-object p1, v0, p1

    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->bindItemData(Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;Ljava/io/File;)V

    return-object p3
.end method

.method public setFileList([Ljava/io/File;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->fileList:[Ljava/io/File;

    .line 43
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->notifyDataSetChanged()V

    return-void
.end method
