.class public Lcom/umeng/union/internal/x;
.super Ljava/lang/Object;
.source "UMAdLoadModelFactory.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)Lcom/umeng/union/internal/w;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/umeng/union/internal/w;",
            ">(",
            "Lcom/umeng/union/api/UMUnionApi$AdType;",
            "Lcom/umeng/union/api/UMUnionApi$AdLoadListener;",
            ")TT;"
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/umeng/union/internal/x$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_0

    .line 23
    :pswitch_0
    new-instance v0, Lcom/umeng/union/internal/o0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/o0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    goto :goto_0

    .line 24
    :pswitch_1
    new-instance v0, Lcom/umeng/union/internal/f0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/f0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    goto :goto_0

    .line 25
    :pswitch_2
    new-instance v0, Lcom/umeng/union/internal/h0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/h0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    goto :goto_0

    .line 26
    :pswitch_3
    new-instance v0, Lcom/umeng/union/internal/j0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/j0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    goto :goto_0

    .line 27
    :pswitch_4
    new-instance v0, Lcom/umeng/union/internal/p0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/p0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    goto :goto_0

    .line 28
    :pswitch_5
    new-instance v0, Lcom/umeng/union/internal/k0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/k0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    goto :goto_0

    .line 29
    :pswitch_6
    new-instance v0, Lcom/umeng/union/internal/a0;

    invoke-direct {v0, p0, p1}, Lcom/umeng/union/internal/a0;-><init>(Lcom/umeng/union/api/UMUnionApi$AdType;Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
