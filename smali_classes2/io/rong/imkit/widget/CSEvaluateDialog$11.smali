.class Lio/rong/imkit/widget/CSEvaluateDialog$11;
.super Ljava/lang/Object;
.source "CSEvaluateDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/CSEvaluateDialog;->showStarMessage(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

.field final synthetic val$resolvedBtn:Landroid/widget/ImageView;

.field final synthetic val$resolvingBtn:Landroid/widget/ImageView;

.field final synthetic val$unresolvedBtn:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    iput-object p2, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->val$resolvedBtn:Landroid/widget/ImageView;

    iput-object p3, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->val$resolvingBtn:Landroid/widget/ImageView;

    iput-object p4, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->val$unresolvedBtn:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 232
    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->UNRESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    invoke-static {v0, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$402(Lio/rong/imkit/widget/CSEvaluateDialog;Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;)Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    .line 233
    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->val$resolvedBtn:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$drawable;->rc_cs_resolved:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 234
    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->val$resolvingBtn:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$drawable;->rc_cs_follow:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 235
    iget-object v0, p0, Lio/rong/imkit/widget/CSEvaluateDialog$11;->val$unresolvedBtn:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lio/rong/imkit/R$drawable;->rc_cs_unresolved_hover:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
