.class public Lio/rong/imkit/widget/ArraysDialogFragment;
.super Lio/rong/imkit/widget/BaseDialogFragment;
.source "ArraysDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/ArraysDialogFragment$OnArraysDialogItemListener;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final ARGS_ARRAYS:Ljava/lang/String; = "args_arrays"


# instance fields
.field private count:I

.field private mItemListener:Lio/rong/imkit/widget/ArraysDialogFragment$OnArraysDialogItemListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lio/rong/imkit/widget/BaseDialogFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/widget/ArraysDialogFragment;)Lio/rong/imkit/widget/ArraysDialogFragment$OnArraysDialogItemListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lio/rong/imkit/widget/ArraysDialogFragment;->mItemListener:Lio/rong/imkit/widget/ArraysDialogFragment$OnArraysDialogItemListener;

    return-object p0
.end method

.method public static newInstance(Ljava/lang/String;[Ljava/lang/String;)Lio/rong/imkit/widget/ArraysDialogFragment;
    .locals 2

    .line 25
    new-instance p0, Lio/rong/imkit/widget/ArraysDialogFragment;

    invoke-direct {p0}, Lio/rong/imkit/widget/ArraysDialogFragment;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "args_arrays"

    .line 27
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 28
    invoke-virtual {p0, v0}, Lio/rong/imkit/widget/ArraysDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 33
    iget v0, p0, Lio/rong/imkit/widget/ArraysDialogFragment;->count:I

    return v0
.end method

.method public setArraysDialogItemListener(Lio/rong/imkit/widget/ArraysDialogFragment$OnArraysDialogItemListener;)Lio/rong/imkit/widget/ArraysDialogFragment;
    .locals 0

    .line 41
    iput-object p1, p0, Lio/rong/imkit/widget/ArraysDialogFragment;->mItemListener:Lio/rong/imkit/widget/ArraysDialogFragment$OnArraysDialogItemListener;

    return-object p0
.end method

.method public setCount(I)V
    .locals 0

    .line 37
    iput p1, p0, Lio/rong/imkit/widget/ArraysDialogFragment;->count:I

    return-void
.end method

.method public show(Landroid/support/v4/app/FragmentManager;)V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lio/rong/imkit/widget/ArraysDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "args_arrays"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 51
    array-length v1, v0

    invoke-virtual {p0, v1}, Lio/rong/imkit/widget/ArraysDialogFragment;->setCount(I)V

    .line 52
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    .line 54
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/v4/app/Fragment;

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 58
    invoke-static {p1, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/widget/ArraysDialogFragment$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/widget/ArraysDialogFragment$1;-><init>(Lio/rong/imkit/widget/ArraysDialogFragment;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    :cond_0
    return-void
.end method
