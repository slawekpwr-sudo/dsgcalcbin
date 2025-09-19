.class public final Lme/kareluo/ui/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lme/kareluo/ui/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final PopLayout:[I

.field public static final PopLayout_bulgeSize:I = 0x0

.field public static final PopLayout_offsetSize:I = 0x1

.field public static final PopLayout_radiusSize:I = 0x2

.field public static final PopLayout_siteMode:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 52
    fill-array-data v0, :array_0

    sput-object v0, Lme/kareluo/ui/R$styleable;->PopLayout:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f040057
        0x7f04019b
        0x7f0401e7
        0x7f04020d
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
