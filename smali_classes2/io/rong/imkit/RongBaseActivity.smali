.class public Lio/rong/imkit/RongBaseActivity;
.super Landroid/app/Activity;
.source "RongBaseActivity.java"


# instance fields
.field private mContentView:Landroid/widget/ViewFlipper;

.field protected searchButton:Landroid/widget/ImageView;

.field protected titleContainer:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-static {p1}, Lio/rong/imkit/utilities/LangUtils;->getConfigurationContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    .line 25
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    sget p1, Lio/rong/imkit/R$layout;->rc_base_activity_layout:I

    invoke-super {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    .line 32
    sget p1, Lio/rong/imkit/R$id;->rc_ac_ll_base_title:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/RongBaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/rong/imkit/RongBaseActivity;->titleContainer:Landroid/view/ViewGroup;

    .line 33
    sget p1, Lio/rong/imkit/R$id;->rc_search:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/RongBaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lio/rong/imkit/RongBaseActivity;->searchButton:Landroid/widget/ImageView;

    .line 34
    sget p1, Lio/rong/imkit/R$id;->rc_action_bar_back:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/RongBaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 35
    new-instance v0, Lio/rong/imkit/RongBaseActivity$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/RongBaseActivity$1;-><init>(Lio/rong/imkit/RongBaseActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    sget p1, Lio/rong/imkit/R$id;->rc_base_container:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/RongBaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ViewFlipper;

    iput-object p1, p0, Lio/rong/imkit/RongBaseActivity;->mContentView:Landroid/widget/ViewFlipper;

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 53
    invoke-static {p0, p2}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    invoke-static {p0, p2, p3}, Lio/rong/imkit/utilities/PermissionCheckUtil;->getNotGrantedPermissionMsg(Landroid/content/Context;[Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->showRequestPermissionFailedAlter(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 56
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method public setContentView(I)V
    .locals 3

    .line 46
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 47
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 48
    iget-object v1, p0, Lio/rong/imkit/RongBaseActivity;->mContentView:Landroid/widget/ViewFlipper;

    invoke-virtual {v1, p1, v0}, Landroid/widget/ViewFlipper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
