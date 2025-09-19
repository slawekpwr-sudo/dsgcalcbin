.class Lio/rong/imkit/widget/CSEvaluateDialog$7;
.super Ljava/lang/Object;
.source "CSEvaluateDialog.java"

# interfaces
.implements Landroid/widget/RatingBar$OnRatingBarChangeListener;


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

.field final synthetic val$evaluateLevel:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/CSEvaluateDialog;Landroid/widget/TextView;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    iput-object p2, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->val$evaluateLevel:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRatingChanged(Landroid/widget/RatingBar;FZ)V
    .locals 1

    .line 185
    invoke-virtual {p1}, Landroid/widget/RatingBar;->getId()I

    move-result p1

    sget p3, Lio/rong/imkit/R$id;->rc_rating_bar:I

    if-ne p1, p3, :cond_4

    const/high16 p1, 0x40a00000    # 5.0f

    cmpl-float p3, p2, p1

    if-ltz p3, :cond_0

    .line 187
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 p2, 0x5

    invoke-static {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$302(Lio/rong/imkit/widget/CSEvaluateDialog;I)I

    .line 188
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->val$evaluateLevel:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_cs_very_satisfactory:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_0
    const/high16 p3, 0x40800000    # 4.0f

    cmpl-float v0, p2, p3

    if-ltz v0, :cond_1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_1

    .line 190
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 p2, 0x4

    invoke-static {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$302(Lio/rong/imkit/widget/CSEvaluateDialog;I)I

    .line 191
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->val$evaluateLevel:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_cs_satisfactory:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_1
    const/high16 p1, 0x40400000    # 3.0f

    cmpl-float v0, p2, p1

    if-ltz v0, :cond_2

    cmpg-float p3, p2, p3

    if-gez p3, :cond_2

    .line 193
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 p2, 0x3

    invoke-static {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$302(Lio/rong/imkit/widget/CSEvaluateDialog;I)I

    .line 194
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->val$evaluateLevel:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_cs_average:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_2
    const/high16 p3, 0x40000000    # 2.0f

    cmpl-float p3, p2, p3

    if-ltz p3, :cond_3

    cmpg-float p1, p2, p1

    if-gez p1, :cond_3

    .line 196
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 p2, 0x2

    invoke-static {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$302(Lio/rong/imkit/widget/CSEvaluateDialog;I)I

    .line 197
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->val$evaluateLevel:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_cs_unsatisfactory:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 199
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->this$0:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->access$302(Lio/rong/imkit/widget/CSEvaluateDialog;I)I

    .line 200
    iget-object p1, p0, Lio/rong/imkit/widget/CSEvaluateDialog$7;->val$evaluateLevel:Landroid/widget/TextView;

    sget p2, Lio/rong/imkit/R$string;->rc_cs_very_unsatisfactory:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    :cond_4
    :goto_0
    return-void
.end method
