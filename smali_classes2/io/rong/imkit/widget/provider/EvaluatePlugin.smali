.class public Lio/rong/imkit/widget/provider/EvaluatePlugin;
.super Ljava/lang/Object;
.source "EvaluatePlugin.java"

# interfaces
.implements Lio/rong/imkit/plugin/IPluginModule;
.implements Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;


# instance fields
.field private mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

.field private mResolvedButton:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-boolean p1, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mResolvedButton:Z

    return-void
.end method


# virtual methods
.method public obtainDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 25
    sget v0, Lio/rong/imkit/R$drawable;->rc_cs_evaluate_selector:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public obtainTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 30
    sget v0, Lio/rong/imkit/R$string;->rc_cs_evaluate:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onClick(Landroid/support/v4/app/Fragment;Lio/rong/imkit/RongExtension;)V
    .locals 2

    .line 35
    new-instance v0, Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 36
    iget-object p1, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    iget-boolean v0, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mResolvedButton:Z

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStarMessage(Z)V

    .line 37
    iget-object p1, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setClickListener(Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;)V

    .line 38
    invoke-virtual {p2}, Lio/rong/imkit/RongExtension;->collapseExtension()V

    return-void
.end method

.method public onEvaluateCanceled()V
    .locals 1

    .line 49
    iget-object v0, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    return-void
.end method

.method public onEvaluateSubmit()V
    .locals 1

    .line 43
    iget-object v0, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lio/rong/imkit/widget/provider/EvaluatePlugin;->mEvaluateDialog:Lio/rong/imkit/widget/CSEvaluateDialog;

    return-void
.end method
