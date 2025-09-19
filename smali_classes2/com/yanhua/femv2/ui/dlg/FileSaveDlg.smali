.class public Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
.super Landroid/app/Dialog;
.source "FileSaveDlg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;,
        Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;,
        Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;
    }
.end annotation


# instance fields
.field private backButton:Landroid/widget/TextView;

.field private currentDirView:Landroid/widget/TextView;

.field private fileNameLayout:Landroid/widget/LinearLayout;

.field private fileNameView:Landroid/widget/EditText;

.field private listView:Landroid/widget/ListView;

.field loadAnim:Landroid/graphics/drawable/AnimationDrawable;

.field private loadingDlg:Landroid/widget/ImageView;

.field private mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;

.field private mContext:Landroid/content/Context;

.field private mCurrentDir:Ljava/io/File;

.field private mIsContainDir:Z

.field private mIsUsrSelFile:Z

.field private mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mListener:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;

.field private mPromptDlg:Landroid/app/Dialog;

.field private mRootPath:Ljava/lang/String;

.field private mSaveSuffixList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSuffixList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTitle:Ljava/lang/String;

.field private saveButton:Landroid/widget/TextView;

.field private titleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f1100cb

    .line 64
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x1

    .line 46
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsContainDir:Z

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsUsrSelFile:Z

    .line 65
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p2, 0x1

    .line 46
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsContainDir:Z

    const/4 p2, 0x0

    .line 51
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsUsrSelFile:Z

    .line 70
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p2, 0x1

    .line 46
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsContainDir:Z

    const/4 p2, 0x0

    .line 51
    iput-boolean p2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsUsrSelFile:Z

    .line 75
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/widget/EditText;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameView:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Z)Z
    .locals 0

    .line 39
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsUsrSelFile:Z

    return p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/io/File;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->resetFileList()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/lang/String;)Z
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->isValidateSuffix(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/app/Dialog;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mPromptDlg:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$802(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mPromptDlg:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/lang/String;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->callCallback(Ljava/lang/String;)V

    return-void
.end method

.method private callCallback(Ljava/lang/String;)V
    .locals 2

    .line 199
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mListener:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;

    if-eqz p1, :cond_0

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameView:Landroid/widget/EditText;

    .line 201
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-interface {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;->usrSavePath(Ljava/lang/String;)V

    .line 203
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->dismiss()V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 3

    .line 79
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mContext:Landroid/content/Context;

    .line 80
    instance-of v0, p1, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;

    if-eqz v0, :cond_0

    .line 81
    move-object v0, p1

    check-cast v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mListener:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;

    .line 82
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSuffixList:Ljava/util/List;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    .line 87
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00a5

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 88
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setContentView(Landroid/view/View;)V

    .line 89
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 90
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 91
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 92
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 94
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mRootPath:Ljava/lang/String;

    .line 95
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mRootPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    const v0, 0x7f1003e7

    .line 96
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mTitle:Ljava/lang/String;

    .line 97
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;

    const v0, 0x7f0904ae

    .line 99
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->titleView:Landroid/widget/TextView;

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->titleView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0900be

    .line 101
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->currentDirView:Landroid/widget/TextView;

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->currentDirView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090243

    .line 103
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->loadingDlg:Landroid/widget/ImageView;

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->loadingDlg:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->loadingDlg:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->loadAnim:Landroid/graphics/drawable/AnimationDrawable;

    const v0, 0x7f090156

    .line 106
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->listView:Landroid/widget/ListView;

    const v0, 0x7f09006f

    .line 107
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->backButton:Landroid/widget/TextView;

    const v0, 0x7f0903e4

    .line 108
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->saveButton:Landroid/widget/TextView;

    const v0, 0x7f09014e

    .line 109
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameLayout:Landroid/widget/LinearLayout;

    const v0, 0x7f090188

    .line 110
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameView:Landroid/widget/EditText;

    .line 111
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060111

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->backButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->saveButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->listView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 115
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->resetFileList()V

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->listView:Landroid/widget/ListView;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 137
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->backButton:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->saveButton:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private isValidateSuffix(Ljava/lang/String;)Z
    .locals 4

    .line 257
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 259
    :cond_0
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    const/16 v0, 0x2e

    .line 261
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gez v0, :cond_2

    return v2

    :cond_2
    add-int/lit8 v3, v0, 0x1

    .line 265
    :try_start_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 266
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 267
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :cond_4
    :goto_0
    return v1

    :catch_0
    return v2

    :cond_5
    :goto_1
    return v1
.end method

.method private resetFileList()V
    .locals 4

    .line 273
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 274
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 275
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->notifyDataSetChanged()V

    goto :goto_0

    .line 277
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mList:Ljava/util/List;

    .line 279
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->currentDirView:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "%s%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->backButton:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->currentDirView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 281
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSuffixList:Ljava/util/List;

    iget-boolean v2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsContainDir:Z

    invoke-static {v0, v1, v2, v3}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;Ljava/util/List;ZZ)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 284
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 285
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 286
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->notifyDataSetChanged()V

    :cond_2
    return-void
.end method


# virtual methods
.method public hiddenKeyboard()V
    .locals 3

    .line 339
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mContext:Landroid/content/Context;

    const-string v1, "input_method"

    .line 340
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 341
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameView:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 342
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameView:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 344
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 251
    invoke-super {p0, p1}, Landroid/app/Dialog;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 1

    .line 214
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    .line 215
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->currentDirView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mCurrentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->resetFileList()V

    return-object p0
.end method

.method public setFileName(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 2

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 245
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->fileNameView:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setIsContainDir(Z)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 0

    .line 238
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mIsContainDir:Z

    .line 239
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->resetFileList()V

    return-object p0
.end method

.method public setListener(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mListener:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;

    return-void
.end method

.method public setRootDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 0

    .line 210
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mRootPath:Ljava/lang/String;

    return-object p0
.end method

.method public setSaveSuffixList(Ljava/util/List;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 230
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 233
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 234
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 231
    :cond_1
    :goto_1
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSaveSuffixList:Ljava/util/List;

    :cond_2
    return-object p0
.end method

.method public setSuffixList(Ljava/util/List;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;"
        }
    .end annotation

    .line 225
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mSuffixList:Ljava/util/List;

    .line 226
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->resetFileList()V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
    .locals 1

    .line 220
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mTitle:Ljava/lang/String;

    .line 221
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->titleView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->mTitle:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method
