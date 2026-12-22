'use client'

import { useForm, type UseFormReturn } from 'react-hook-form'
import { zodResolver } from '@hookform/resolvers/zod'
import { z } from 'zod'
import { useTransition, useEffect, useState } from 'react'
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from '@/components/ui/dialog'
import { Button } from '@/components/ui/button'
import {
  Form,
  FormControl,
  FormField,
  FormItem,
  FormLabel,
  FormMessage,
} from '@/components/ui/form'
import { Input } from '@/components/ui/input'
import { Textarea } from '@/components/ui/textarea'
import { Checkbox } from '@/components/ui/checkbox'
import { createProfessional, updateProfessional, createProfessionalAccount } from '@/features/admin/actions'
import { SPECIALTIES } from '@/lib/specialties'
import { toast } from 'sonner'
import { createClient } from '@/lib/supabase/client'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import { ProfessionalAvailabilityTimingsEditor } from './ProfessionalAvailabilityTimingsEditor'

const professionalSchema = z.object({
  user_id: z.string().uuid('Invalid user ID'),
  specialization: z.string().min(1, 'Specialization is required'),
  license_number: z.string().min(1, 'License number is required'),
  bio: z.string().optional().nullable(),
  years_of_experience: z.number().int().min(0).optional().nullable(),
  consultation_fee: z.number().int().min(0).optional().nullable(),
  is_verified: z.boolean(),
  city: z.string().optional().nullable(),
})

type ProfessionalFormData = z.infer<typeof professionalSchema>

// New-account mode: no existing user is selected. The admin enters the same
// details captured at registration (name / email) plus the professional profile.
// This creates a real login account and emails the credentials.
const professionalAccountSchema = z.object({
  name: z.string().trim().min(2, 'Name must be at least 2 characters'),
  email: z.string().trim().email('Enter a valid email'),
  password: z.string().min(8, 'Password must be at least 8 characters').max(72, 'Password is too long'),
  phone: z.string().optional().nullable(),
  specialization: z.string().min(1, 'Specialization is required'),
  license_number: z.string().min(1, 'License number is required'),
  bio: z.string().optional().nullable(),
  years_of_experience: z.number().int().min(0).optional().nullable(),
  consultation_fee: z.number().int().min(0).optional().nullable(),
  is_verified: z.boolean(),
  city: z.string().optional().nullable(),
})

type ProfessionalAccountFormData = z.infer<typeof professionalAccountSchema>

type ProfessionalDialogProfessional = {
  /** `professional_profiles` row id — omit when this user has role professional but no profile row yet */
  id?: string
  user_id: string
  specialization: string
  license_number: string
  bio: string | null
  years_of_experience: number | null
  consultation_fee: number | null
  is_verified: boolean
  city: string | null
}

interface ProfessionalDialogProps {
  open: boolean
  onOpenChange: (open: boolean) => void
  professional?: ProfessionalDialogProfessional | null
  onSuccess: () => void
}

export function ProfessionalDialog({ open, onOpenChange, professional, onSuccess }: ProfessionalDialogProps) {
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="rounded-2xl max-w-2xl max-h-[90vh] overflow-y-auto">
        {professional ? (
          <ProfessionalProfileForm
            key={professional.id ?? professional.user_id}
            open={open}
            professional={professional}
            onOpenChange={onOpenChange}
            onSuccess={onSuccess}
          />
        ) : (
          <NewProfessionalAccountForm
            key="new-account"
            open={open}
            onOpenChange={onOpenChange}
            onSuccess={onSuccess}
          />
        )}
      </DialogContent>
    </Dialog>
  )
}

/**
 * Edit an existing profile, or fill in a profile for a user that already has the
 * `professional` role but no profile row yet. Does NOT create a login account.
 */
function ProfessionalProfileForm({
  open,
  professional,
  onOpenChange,
  onSuccess,
}: {
  open: boolean
  professional: ProfessionalDialogProfessional
  onOpenChange: (open: boolean) => void
  onSuccess: () => void
}) {
  const [isPending, startTransition] = useTransition()
  const [users, setUsers] = useState<{ id: string; name: string; email: string }[]>([])

  useEffect(() => {
    if (!open) return
    const fetchUsers = async () => {
      const supabase = createClient()
      const { data } = await supabase
        .from('users')
        .select('id, name, email')
        .eq('role', 'professional')
      if (data) setUsers(data)
    }
    fetchUsers()
  }, [open])

  const form = useForm<ProfessionalFormData>({
    resolver: zodResolver(professionalSchema),
    defaultValues: {
      user_id: professional.user_id,
      specialization: professional.specialization ?? '',
      license_number: professional.license_number ?? '',
      bio: professional.bio ?? '',
      years_of_experience: professional.years_of_experience ?? null,
      consultation_fee:
        professional.consultation_fee != null ? professional.consultation_fee / 100 : null,
      is_verified: Boolean(professional.is_verified),
      city: professional.city ?? '',
    },
  })

  const onSubmit = (data: ProfessionalFormData) => {
    startTransition(async () => {
      try {
        const submitData = {
          ...data,
          consultation_fee: data.consultation_fee ? Math.round(data.consultation_fee * 100) : null,
        }
        if (professional.id) {
          const result = await updateProfessional(professional.id, submitData)
          if (!result.success) {
            toast.error(result.error)
            return
          }
          toast.success('Professional updated successfully')
        } else {
          const result = await createProfessional(submitData)
          if (!result.success) {
            toast.error(result.error)
            return
          }
          toast.success('Professional created successfully')
        }
        onSuccess()
      } catch (error: unknown) {
        toast.error(error instanceof Error ? error.message : 'Failed to save professional')
      }
    })
  }

  return (
    <>
      <DialogHeader>
        <DialogTitle>{professional.id ? 'Edit Professional' : 'Add professional profile'}</DialogTitle>
        <DialogDescription>
          {professional.id
            ? 'Update professional information'
            : 'This user is registered as a provider but has no profile row yet. Fill in details below.'}
        </DialogDescription>
      </DialogHeader>
      <Form {...form}>
        <form onSubmit={form.handleSubmit(onSubmit)} className="space-y-4">
          <FormField
            control={form.control}
            name="user_id"
            render={({ field }) => (
              <FormItem>
                <FormLabel>User</FormLabel>
                <Select onValueChange={field.onChange} value={field.value || undefined} disabled={!professional.id}>
                  <FormControl>
                    <SelectTrigger className="rounded-xl">
                      <SelectValue placeholder="Select user" />
                    </SelectTrigger>
                  </FormControl>
                  <SelectContent>
                    {users.map((user) => (
                      <SelectItem key={user.id} value={user.id}>
                        {user.name} ({user.email})
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
                <FormMessage />
              </FormItem>
            )}
          />
          <ProfessionalProfileFields form={form as unknown as SharedProfileForm} />
          {professional.user_id ? (
            <ProfessionalAvailabilityTimingsEditor professionalUserId={professional.user_id} />
          ) : null}
          <DialogFooter>
            <Button type="button" variant="outline" onClick={() => onOpenChange(false)} className="rounded-xl">
              Cancel
            </Button>
            <Button
              type="submit"
              disabled={isPending}
              className="rounded-xl bg-gradient-to-r from-lp-brand to-lp-brand-bright text-lp-on-brand shadow-lg shadow-lp-brand/25 hover:shadow-xl"
            >
              {isPending ? 'Saving...' : professional.id ? 'Update' : 'Create'}
            </Button>
          </DialogFooter>
        </form>
      </Form>
    </>
  )
}

/**
 * Create a brand-new professional: registers a login account with the same
 * details captured at registration (name, email) plus the profile, then emails
 * the new professional their username (email) and a generated password.
 */
function NewProfessionalAccountForm({
  open,
  onOpenChange,
  onSuccess,
}: {
  open: boolean
  onOpenChange: (open: boolean) => void
  onSuccess: () => void
}) {
  const [isPending, startTransition] = useTransition()

  const form = useForm<ProfessionalAccountFormData>({
    resolver: zodResolver(professionalAccountSchema),
    defaultValues: {
      name: '',
      email: '',
      password: '',
      phone: '',
      specialization: '',
      license_number: '',
      bio: '',
      years_of_experience: null,
      consultation_fee: null,
      is_verified: false,
      city: '',
    },
  })

  useEffect(() => {
    if (open) form.reset()
  }, [open, form])

  const onSubmit = (data: ProfessionalAccountFormData) => {
    startTransition(async () => {
      try {
        const result = await createProfessionalAccount({
          name: data.name,
          email: data.email,
          password: data.password,
          phone: data.phone?.trim() || null,
          specialization: data.specialization,
          license_number: data.license_number,
          bio: data.bio?.trim() || null,
          years_of_experience: data.years_of_experience ?? null,
          consultation_fee: data.consultation_fee ? Math.round(data.consultation_fee * 100) : null,
          is_verified: data.is_verified,
          city: data.city?.trim() || null,
        })
        if (!result.success) {
          toast.error(result.error)
          return
        }
        if (result.warning) {
          toast.warning(result.warning)
        } else {
          toast.success('Professional account created. Login details emailed to the professional.')
        }
        onSuccess()
      } catch (error: unknown) {
        toast.error(error instanceof Error ? error.message : 'Failed to create professional')
      }
    })
  }

  return (
    <>
      <DialogHeader>
        <DialogTitle>Add New Professional</DialogTitle>
        <DialogDescription>
          Registers a login account with the email and password you set. The professional is emailed a set-password link (password is never sent in email).
        </DialogDescription>
      </DialogHeader>
      <Form {...form}>
        <form onSubmit={form.handleSubmit(onSubmit)} className="space-y-4">
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
            <FormField
              control={form.control}
              name="name"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Full name</FormLabel>
                  <FormControl>
                    <Input {...field} placeholder="Dr. Jane Doe" className="rounded-xl" />
                  </FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
            <FormField
              control={form.control}
              name="email"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Email (used as username)</FormLabel>
                  <FormControl>
                    <Input {...field} type="email" placeholder="jane@example.com" className="rounded-xl" />
                  </FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
          </div>
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
            <FormField
              control={form.control}
              name="phone"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Phone (optional)</FormLabel>
                  <FormControl>
                    <Input {...field} value={field.value || ''} className="rounded-xl" />
                  </FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
            <FormField
              control={form.control}
              name="password"
              render={({ field }) => (
                <FormItem>
                  <FormLabel>Password</FormLabel>
                  <FormControl>
                    <Input
                      {...field}
                      type="text"
                      autoComplete="new-password"
                      placeholder="At least 8 characters"
                      className="rounded-xl"
                    />
                  </FormControl>
                  <FormMessage />
                </FormItem>
              )}
            />
          </div>
          <ProfessionalProfileFields form={form} />
          <p className="rounded-xl bg-lp-surface-container-low/60 px-3 py-2 text-xs text-lp-on-surface-variant">
            The professional receives an email with their login address and instructions to set a password via
            Forgot password. The password you enter here is not emailed.
          </p>
          <DialogFooter>
            <Button type="button" variant="outline" onClick={() => onOpenChange(false)} className="rounded-xl">
              Cancel
            </Button>
            <Button
              type="submit"
              disabled={isPending}
              className="rounded-xl bg-gradient-to-r from-lp-brand to-lp-brand-bright text-lp-on-brand shadow-lg shadow-lp-brand/25 hover:shadow-xl"
            >
              {isPending ? 'Creating…' : 'Create & send credentials'}
            </Button>
          </DialogFooter>
        </form>
      </Form>
    </>
  )
}

/**
 * Shared profile fields used by both the create-account and edit-profile forms.
 * Both form shapes include these keys, so the field names line up.
 */
// Both form schemas contain these shared profile fields, so a single component
// serves both. The account schema is a superset, so we type against it.
type SharedProfileForm = UseFormReturn<ProfessionalAccountFormData>

function ProfessionalProfileFields({ form }: { form: SharedProfileForm }) {
  return (
    <>
      <FormField
        control={form.control}
        name="specialization"
        render={({ field }) => (
          <FormItem>
            <FormLabel>Specialization</FormLabel>
            <Select onValueChange={field.onChange} value={field.value || undefined}>
              <FormControl>
                <SelectTrigger className="rounded-xl">
                  <SelectValue placeholder="Select specialization" />
                </SelectTrigger>
              </FormControl>
              <SelectContent>
                {SPECIALTIES.map((spec) => (
                  <SelectItem key={spec} value={spec}>
                    {spec}
                  </SelectItem>
                ))}
              </SelectContent>
            </Select>
            <FormMessage />
          </FormItem>
        )}
      />
      <FormField
        control={form.control}
        name="license_number"
        render={({ field }) => (
          <FormItem>
            <FormLabel>License Number</FormLabel>
            <FormControl>
              <Input {...field} value={field.value ?? ''} className="rounded-xl" />
            </FormControl>
            <FormMessage />
          </FormItem>
        )}
      />
      <FormField
        control={form.control}
        name="bio"
        render={({ field }) => (
          <FormItem>
            <FormLabel>Bio</FormLabel>
            <FormControl>
              <Textarea {...field} value={field.value || ''} className="rounded-xl" />
            </FormControl>
            <FormMessage />
          </FormItem>
        )}
      />
      <div className="grid grid-cols-2 gap-4">
        <FormField
          control={form.control}
          name="years_of_experience"
          render={({ field }) => (
            <FormItem>
              <FormLabel>Years of Experience</FormLabel>
              <FormControl>
                <Input
                  type="number"
                  {...field}
                  value={field.value ?? ''}
                  onChange={(e) => field.onChange(e.target.value ? parseInt(e.target.value) : null)}
                  className="rounded-xl"
                />
              </FormControl>
              <FormMessage />
            </FormItem>
          )}
        />
        <FormField
          control={form.control}
          name="consultation_fee"
          render={({ field }) => (
            <FormItem>
              <FormLabel>Consultation Fee (₹)</FormLabel>
              <FormControl>
                <Input
                  type="number"
                  step="0.01"
                  {...field}
                  value={field.value ?? ''}
                  onChange={(e) => field.onChange(e.target.value ? parseFloat(e.target.value) : null)}
                  className="rounded-xl"
                />
              </FormControl>
              <FormMessage />
            </FormItem>
          )}
        />
      </div>
      <FormField
        control={form.control}
        name="city"
        render={({ field }) => (
          <FormItem>
            <FormLabel>City</FormLabel>
            <FormControl>
              <Input {...field} value={field.value || ''} className="rounded-xl" />
            </FormControl>
            <FormMessage />
          </FormItem>
        )}
      />
      <FormField
        control={form.control}
        name="is_verified"
        render={({ field }) => (
          <FormItem className="flex flex-row items-start space-x-3 space-y-0">
            <FormControl>
              <Checkbox checked={field.value} onCheckedChange={field.onChange} />
            </FormControl>
            <div className="space-y-1 leading-none">
              <FormLabel>Verified</FormLabel>
            </div>
          </FormItem>
        )}
      />
    </>
  )
}
