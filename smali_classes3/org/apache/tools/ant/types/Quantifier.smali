.class public Lorg/apache/tools/ant/types/Quantifier;
.super Lorg/apache/tools/ant/types/EnumeratedAttribute;
.source "Quantifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/Quantifier$Predicate;
    }
.end annotation


# static fields
.field public static final ALL:Lorg/apache/tools/ant/types/Quantifier;

.field private static final ALL_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final ANY:Lorg/apache/tools/ant/types/Quantifier;

.field private static final ANY_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final MAJORITY:Lorg/apache/tools/ant/types/Quantifier;

.field private static final MAJORITY_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final NONE:Lorg/apache/tools/ant/types/Quantifier;

.field private static final NONE_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field public static final ONE:Lorg/apache/tools/ant/types/Quantifier;

.field private static final ONE_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field private static final PREDS:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const-string v0, "all"

    const-string v1, "each"

    const-string v2, "every"

    const-string v3, "any"

    const-string v4, "some"

    const-string v5, "one"

    const-string v6, "majority"

    const-string v7, "most"

    const-string v8, "none"

    .line 39
    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->VALUES:[Ljava/lang/String;

    .line 44
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    const-string v1, "all"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ALL:Lorg/apache/tools/ant/types/Quantifier;

    .line 46
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    const-string v1, "any"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ANY:Lorg/apache/tools/ant/types/Quantifier;

    .line 48
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    const-string v1, "one"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ONE:Lorg/apache/tools/ant/types/Quantifier;

    .line 50
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    const-string v1, "majority"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->MAJORITY:Lorg/apache/tools/ant/types/Quantifier;

    .line 52
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier;

    const-string v1, "none"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Quantifier;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->NONE:Lorg/apache/tools/ant/types/Quantifier;

    .line 58
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$1;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Quantifier$1;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ALL_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 62
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$2;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Quantifier$2;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ANY_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 66
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$3;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Quantifier$3;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->ONE_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 70
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$4;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Quantifier$4;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->MAJORITY_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 74
    new-instance v0, Lorg/apache/tools/ant/types/Quantifier$5;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/Quantifier$5;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->NONE_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 78
    sget-object v0, Lorg/apache/tools/ant/types/Quantifier;->VALUES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lorg/apache/tools/ant/types/Quantifier$Predicate;

    sput-object v0, Lorg/apache/tools/ant/types/Quantifier;->PREDS:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    .line 82
    sget-object v0, Lorg/apache/tools/ant/types/Quantifier;->PREDS:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->ALL_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v2, 0x1

    .line 83
    aput-object v1, v0, v2

    const/4 v2, 0x2

    .line 84
    aput-object v1, v0, v2

    .line 85
    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->ANY_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v2, 0x4

    .line 86
    aput-object v1, v0, v2

    .line 87
    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->ONE_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 88
    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->MAJORITY_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const/4 v2, 0x7

    .line 89
    aput-object v1, v0, v2

    .line 90
    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->NONE_PRED:Lorg/apache/tools/ant/types/Quantifier$Predicate;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lorg/apache/tools/ant/types/EnumeratedAttribute;-><init>()V

    .line 105
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Quantifier;->setValue(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public evaluate(II)Z
    .locals 2

    .line 138
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Quantifier;->getIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 142
    sget-object v1, Lorg/apache/tools/ant/types/Quantifier;->PREDS:[Lorg/apache/tools/ant/types/Quantifier$Predicate;

    aget-object v0, v1, v0

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/types/Quantifier$Predicate;->eval(II)Z

    move-result p1

    return p1

    .line 140
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "Quantifier value not set."

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public evaluate([Z)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 123
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 124
    aget-boolean v2, p1, v0

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 128
    :cond_1
    array-length p1, p1

    sub-int/2addr p1, v1

    invoke-virtual {p0, v1, p1}, Lorg/apache/tools/ant/types/Quantifier;->evaluate(II)Z

    move-result p1

    return p1
.end method

.method public getValues()[Ljava/lang/String;
    .locals 1

    .line 113
    sget-object v0, Lorg/apache/tools/ant/types/Quantifier;->VALUES:[Ljava/lang/String;

    return-object v0
.end method
