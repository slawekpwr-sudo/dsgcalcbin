.class public Lcom/yanhua/femv2/activity/FileManagerActivity;
.super Landroid/app/Activity;
.source "FileManagerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field public static final DEF_FILE_NAME:Ljava/lang/String; = "def_file_name"

.field public static final DEF_PATH:Ljava/lang/String; = "def_file_path"

.field public static final FILE_DATA_PATH:Ljava/lang/String; = "file_data_path"

.field public static final FILE_FILTER_LIST:Ljava/lang/String; = "file_filter_list"

.field public static final IS_HIDE_BTM_INPUT_LAYOUT:Ljava/lang/String; = "is_hide_btm_input_layout"

.field public static final ORIENTATION:Ljava/lang/String; = "orientation"

.field public static final RET_FILE_PATH:Ljava/lang/String; = "ret_file_path"

.field private static final TAG:Ljava/lang/String;

.field public static final TITLE:Ljava/lang/String; = "title"

.field public static final TYPE:Ljava/lang/String; = "type"

.field public static final TYPE_SAVE:I = 0x1

.field public static final TYPE_SELECT:I


# instance fields
.field private adapter:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

.field private animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

.field private currentFile:Ljava/io/File;

.field private dirItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private dirList:Landroid/widget/LinearLayout;

.field private dirScrollView:Landroid/widget/HorizontalScrollView;

.field private fileDataPath:Ljava/lang/String;

.field private fileNameET:Landroid/widget/EditText;

.field private filterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;

.field private isNeedLoad:Z

.field private ishideBtmLayout:Z

.field private progressLayout:Landroid/widget/LinearLayout$LayoutParams;

.field private progressView:Landroid/view/View;

.field private rootPath:Ljava/lang/String;

.field private type:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/yanhua/femv2/activity/FileManagerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/FileManagerActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirItems:Ljava/util/List;

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->filterList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/widget/EditText;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/FileManagerActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->editViewClearFocus()V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/util/List;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->filterList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/FileManagerActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->stopProgressAnim()V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/view/View;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/os/Handler;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/io/File;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    return-object p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/FileManagerActivity;)Lcom/yanhua/femv2/adapter/FileManagerAdapter;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->adapter:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setDirLs(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/FileManagerActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->reloadData()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/FileManagerActivity;)I
    .locals 0

    .line 42
    iget p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->type:I

    return p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/FileManagerActivity;)Ljava/lang/String;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileDataPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/FileManagerActivity;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->processWriteFile(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/FileManagerActivity;)Landroid/widget/HorizontalScrollView;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirScrollView:Landroid/widget/HorizontalScrollView;

    return-object p0
.end method

.method private dismissKeyboard()V
    .locals 3

    :try_start_0
    const-string v0, "input_method"

    .line 421
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 423
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 426
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private editViewClearFocus()V
    .locals 1

    .line 394
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->dismissKeyboard()V

    .line 395
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    return-void
.end method

.method private finishWithPath(Ljava/lang/String;)V
    .locals 2

    .line 289
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ret_file_path"

    .line 290
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 291
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setResult(ILandroid/content/Intent;)V

    .line 292
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->finish()V

    return-void
.end method

.method private processWriteFile(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 284
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/FileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 285
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->finishWithPath(Ljava/lang/String;)V

    return-void
.end method

.method private reloadData()V
    .locals 2

    .line 341
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 342
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->startProgressAnim()V

    .line 344
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FileManagerActivity$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FileManagerActivity$5;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setDirLs(Ljava/lang/String;)V
    .locals 8

    .line 295
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->editViewClearFocus()V

    .line 296
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 298
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 299
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 301
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 302
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 304
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p1, v3

    .line 306
    invoke-static {v4}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 308
    :cond_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 310
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v5

    const v6, 0x7f0c0182

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 311
    iget-object v6, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->rootPath:Ljava/lang/String;

    invoke-static {v6}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->rootPath:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v6, v7, :cond_2

    .line 312
    new-instance v6, Lcom/yanhua/femv2/activity/FileManagerActivity$3;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/activity/FileManagerActivity$3;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 323
    :cond_2
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 325
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 326
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    iget-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirItems:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    iget-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 330
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirList:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressLayout:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/FileManagerActivity$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FileManagerActivity$4;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    return-void
.end method

.method private setFileNameEditTextHint()V
    .locals 2

    .line 399
    iget v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->type:I

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 404
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    const v1, 0x7f1001e3

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 401
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    const v1, 0x7f100404

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private startProgressAnim()V
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 412
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    return-void
.end method

.method private stopProgressAnim()V
    .locals 1

    .line 415
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 416
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 255
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onCancelBtn(Landroid/view/View;)V
    .locals 0

    .line 230
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->finish()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    if-eqz p1, :cond_1

    .line 265
    instance-of v0, p1, Lcom/yanhua/femv2/ui/dlg/InputDlg;

    if-eqz v0, :cond_1

    .line 266
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    const/4 v0, 0x1

    if-ne v0, p2, :cond_1

    .line 268
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    check-cast p1, Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->getInputStr()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 271
    iget-object v2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v1

    aput-object p1, p2, v0

    invoke-static {p2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 273
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->adapter:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->setFileList([Ljava/io/File;)V

    goto :goto_0

    :cond_0
    const p1, 0x7f1000f6

    .line 276
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 275
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 182
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 84
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 85
    sget-object p1, Lcom/yanhua/femv2/activity/FileManagerActivity;->TAG:Ljava/lang/String;

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 86
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setResult(I)V

    const v0, 0x7f0c0031

    .line 87
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setContentView(I)V

    const/4 v0, 0x0

    .line 90
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const v2, 0x7f090047

    .line 94
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "title"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "type"

    .line 95
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->type:I

    const-string v2, "def_file_path"

    .line 96
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "is_hide_btm_input_layout"

    .line 97
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->ishideBtmLayout:Z

    .line 98
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    const-string v2, "def_file_name"

    .line 99
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v3, "file_data_path"

    .line 100
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileDataPath:Ljava/lang/String;

    const-string v3, "file_filter_list"

    .line 101
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->filterList:Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    move-object v2, v0

    .line 114
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 116
    :goto_1
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->handler:Landroid/os/Handler;

    const v1, 0x7f09014c

    .line 118
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    .line 119
    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->type:I

    if-ne v3, v1, :cond_0

    .line 120
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 121
    :cond_0
    iget v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->type:I

    const/16 v2, 0x8

    if-nez v1, :cond_1

    .line 122
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setEnabled(Z)V

    const v1, 0x7f090279

    .line 123
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    const v1, 0x7f090128

    .line 125
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirList:Landroid/widget/LinearLayout;

    const v1, 0x7f09012b

    .line 126
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/HorizontalScrollView;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirScrollView:Landroid/widget/HorizontalScrollView;

    const v1, 0x7f090236

    .line 127
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 128
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->rootPath:Ljava/lang/String;

    .line 129
    iget-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    if-nez v4, :cond_2

    .line 130
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->rootPath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    .line 132
    :cond_2
    new-instance v4, Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    invoke-direct {v4, v0, p0}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;-><init>([Ljava/io/File;Landroid/content/Context;)V

    iput-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->adapter:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    .line 133
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->adapter:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 134
    new-instance v0, Lcom/yanhua/femv2/activity/FileManagerActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FileManagerActivity$1;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 156
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setFileNameEditTextHint()V

    .line 158
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x14

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v4

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ScreenUtil;->dp2px(I)I

    move-result v1

    invoke-direct {v0, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressLayout:Landroid/widget/LinearLayout$LayoutParams;

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressLayout:Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x11

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 160
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    .line 161
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    const v1, 0x7f0800d1

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    .line 163
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->dirList:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressView:Landroid/view/View;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->progressLayout:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    iput-boolean v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->isNeedLoad:Z

    .line 166
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setDirLs(Ljava/lang/String;)V

    const v0, 0x7f090084

    .line 168
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->ishideBtmLayout:Z

    if-nez v1, :cond_3

    const/4 v1, 0x0

    goto :goto_2

    :cond_3
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090099

    .line 169
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->ishideBtmLayout:Z

    if-nez v1, :cond_4

    goto :goto_3

    :cond_4
    const/16 p1, 0x8

    :goto_3
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onNewFolderBtn(Landroid/view/View;)V
    .locals 2

    .line 243
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->editViewClearFocus()V

    .line 244
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/InputDlg;

    const v0, 0x7f1003e3

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1, p0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    const v0, 0x7f1001e3

    .line 246
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->setHint(Ljava/lang/String;)V

    .line 247
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->show()V

    return-void
.end method

.method public onOkBtn(Landroid/view/View;)V
    .locals 4

    .line 186
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->editViewClearFocus()V

    .line 187
    iget p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->type:I

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto/16 :goto_1

    .line 197
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f1001e3

    .line 198
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 201
    :cond_1
    new-instance p1, Ljava/io/File;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 202
    iget-object v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 203
    :cond_2
    iget-object v3, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    :goto_0
    aput-object v3, v1, v2

    iget-object v2, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    .line 204
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 201
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 205
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 206
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1001f4

    .line 207
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 208
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 209
    new-instance v1, Lcom/yanhua/femv2/activity/FileManagerActivity$2;

    invoke-direct {v1, p0, v0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity$2;-><init>(Lcom/yanhua/femv2/activity/FileManagerActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto :goto_1

    .line 223
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileDataPath:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->processWriteFile(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    .line 189
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->fileNameET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    const p1, 0x7f100404

    .line 190
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 194
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->finishWithPath(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public onPreviewBtn(Landroid/view/View;)V
    .locals 1

    .line 233
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->editViewClearFocus()V

    .line 234
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->rootPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 235
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    .line 236
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->adapter:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/FileManagerAdapter;->setFileList([Ljava/io/File;)V

    .line 237
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->currentFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->setDirLs(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const p1, 0x7f10004f

    .line 239
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FileManagerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 174
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 175
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->isNeedLoad:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/FileManagerActivity;->isNeedLoad:Z

    .line 177
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FileManagerActivity;->reloadData()V

    :cond_0
    return-void
.end method
