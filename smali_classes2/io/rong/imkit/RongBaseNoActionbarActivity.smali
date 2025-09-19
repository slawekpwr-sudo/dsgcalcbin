.class public Lio/rong/imkit/RongBaseNoActionbarActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "RongBaseNoActionbarActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 14
    invoke-static {p1}, Lio/rong/imkit/utilities/LangUtils;->getConfigurationContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    .line 15
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method
