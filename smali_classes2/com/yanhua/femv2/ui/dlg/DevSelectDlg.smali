.class public Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;
.super Lcom/yanhua/femv2/ui/dlg/FileDlg;
.source "DevSelectDlg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;,
        Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$Holder;
    }
.end annotation


# instance fields
.field private mAdapter:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;

.field private mFirstPost:I

.field private mListView:Landroid/widget/GridView;

.field private mMainMenu:Lorg/json/JSONArray;

.field private mMenuObject:Lorg/json/JSONObject;

.field private mSubMenu:Lorg/json/JSONArray;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileDlg;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileDlg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/dlg/FileDlg;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)I
    .locals 0

    .line 42
    iget p0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mFirstPost:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;I)I
    .locals 0

    .line 42
    iput p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mFirstPost:I

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mSubMenu:Lorg/json/JSONArray;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mSubMenu:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mMainMenu:Lorg/json/JSONArray;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->resetDirLs(Ljava/lang/String;)V

    return-void
.end method

.method private resetDirLs(Ljava/lang/String;)V
    .locals 8

    .line 193
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 194
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz p1, :cond_4

    .line 196
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 197
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    .line 198
    iput v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mFirstPost:I

    .line 199
    :cond_0
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 200
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    .line 201
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 202
    invoke-static {v4}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 204
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 205
    iget-object v5, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mLayoutInflater:Landroid/view/LayoutInflater;

    const v6, 0x7f0c0182

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 206
    iget-object v6, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-static {v6}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    iget-object v7, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v6, v7, :cond_2

    .line 207
    new-instance v6, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$3;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$3;-><init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    :cond_2
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 215
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 217
    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 220
    :cond_3
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->resetListView(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method private resetListView(Ljava/lang/String;)V
    .locals 0

    .line 225
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;

    if-eqz p1, :cond_0

    .line 226
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected init(Landroid/content/Context;)V
    .locals 7

    .line 60
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/dlg/FileDlg;->init(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 61
    iput v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mFirstPost:I

    const/16 v1, 0x100

    .line 62
    iput v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mType:I

    .line 63
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x7f0c0085

    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v3, 0x7f09012c

    .line 64
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirListLayout:Landroid/widget/LinearLayout;

    const v3, 0x7f0901ae

    .line 65
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/GridView;

    iput-object v3, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mListView:Landroid/widget/GridView;

    .line 66
    new-instance v3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;-><init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V

    iput-object v3, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;

    .line 67
    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mListView:Landroid/widget/GridView;

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;

    invoke-virtual {v3, v4}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 68
    iput-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    const v2, 0x7f090493

    .line 69
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$1;-><init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mListView:Landroid/widget/GridView;

    new-instance v3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$2;-><init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V

    invoke-virtual {v2, v3}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 122
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->setContentView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 123
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->setCancelable(Z)V

    .line 124
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v2, "window"

    .line 127
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 129
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    if-nez p1, :cond_1

    return-void

    .line 132
    :cond_1
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 134
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 135
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 136
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v3, v3

    const-wide v5, 0x3fee666666666666L    # 0.95

    mul-double v3, v3, v5

    double-to-int v3, v3

    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 137
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 138
    iget v0, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v2, v0

    const-wide v4, 0x3feb333333333333L    # 0.85

    mul-double v2, v2, v4

    double-to-int v0, v2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 139
    invoke-virtual {v1, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 144
    invoke-super {p0}, Lcom/yanhua/femv2/ui/dlg/FileDlg;->onBackPressed()V

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 147
    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-le v0, v2, :cond_0

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 149
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    const/4 v0, -0x1

    .line 150
    iput v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mFirstPost:I

    .line 151
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mDirItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->resetListView(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 155
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->onBtnTap(I[Ljava/lang/String;)V

    return-void
.end method

.method public setMenuObject(Lorg/json/JSONObject;)V
    .locals 1

    .line 229
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mMenuObject:Lorg/json/JSONObject;

    .line 231
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mMenuObject:Lorg/json/JSONObject;

    const-string v0, "root"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "menu"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "item"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mMainMenu:Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 233
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 235
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mAdapter:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setRelativePath(Ljava/lang/String;)V
    .locals 2

    .line 172
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    .line 173
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 175
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    .line 176
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    .line 178
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 181
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 184
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 187
    :cond_4
    :goto_0
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 189
    :cond_5
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->resetDirLs(Ljava/lang/String;)V

    return-void
.end method

.method public setRootPath(Ljava/lang/String;)V
    .locals 1

    .line 159
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    .line 160
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 162
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 163
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    .line 164
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 165
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    .line 166
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRootPath:Ljava/lang/String;

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mRelativePath:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 169
    :cond_3
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->resetDirLs(Ljava/lang/String;)V

    return-void
.end method
